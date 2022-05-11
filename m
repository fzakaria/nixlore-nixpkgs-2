From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on slow ./configure
Date: Wed, 11 May 2022 14:58:40 +0000
Message-ID: <172133.c1123891889@nixpkgs.nixlore.dev>
In-Reply-To: <172133@nixpkgs.nixlore.dev>
References: <172133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172133#issuecomment-1123891889
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't get it. How setting `ac_cv_header_stdio_h=yes` in `site.config` is better than setting the same variable in `--cache-file`?

Since `site.config` are supposed to be in `$out` before `installPhase`, using them will be much more hassle.
