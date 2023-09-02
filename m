From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treeewide: refactor waf
Date: Sat, 02 Sep 2023 18:23:50 +0000
Message-ID: <250889.c1703906193@nixpkgs.nixlore.dev>
In-Reply-To: <250889@nixpkgs.nixlore.dev>
References: <250889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250889#issuecomment-1703906193
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `libjack2` as described here: https://github.com/NixOS/nixpkgs/pull/249251#issuecomment-1703885677. The reason for `wafConfigureFlags` being separate is described in https://github.com/NixOS/nixpkgs/commit/a79a8f29bc509b2d51158846c9562e64e1239b4c, to avoid exactly this kind of problem.
