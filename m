From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Thu, 14 Sep 2023 10:11:51 +0000
Message-ID: <254915.c1719165649@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1719165649
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we `rm -r` the vendored `libwebp` instead to have if fail early?
