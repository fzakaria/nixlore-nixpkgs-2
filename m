From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Fri, 03 Feb 2023 08:27:13 +0000
Message-ID: <212086.c1415335271@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1415335271
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It used to work that way and it's pretty easy to do but the bcachefs kernel isn't maintained the same way zen and lqx are, it doesn't get any patch updates after the .0 minor release, so any non-bcachefs issues are not patched until the next minor version.

I see your point, but for me the point of this kernel package is to test bcachefs. If you need something unrelated to work, use the regular kernel!
