From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] writers: add data-centric writers
Date: Thu, 27 Jul 2023 20:38:20 +0000
Message-ID: <244835.c1654536053@nixpkgs.nixlore.dev>
In-Reply-To: <244835@nixpkgs.nixlore.dev>
References: <244835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244835#issuecomment-1654536053
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `writeNginxConfig` when cross-compiling, see #245785 for a fix.
