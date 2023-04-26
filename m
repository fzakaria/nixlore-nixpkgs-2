From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 21:40:09 +0000
Message-ID: <228196.c1524078415@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#issuecomment-1524078415
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: https://github.com/NixOS/nixpkgs/blob/6b843da7083794787d5d098dbabd909dbf26daee/pkgs/development/libraries/fontconfig/make-fonts-conf.xsl#L42-L44
this is probably where `/System/Library/Fonts`, `/Library/Fonts`, `~/Library/Fonts` should be added, guarded with an XSLT parameter so that they are used on Darwin only (list of folders taken from Homebrew's fontconfig).
