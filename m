From: "dedsm" <dedsm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet doesn't unlock on SDDM
Date: Fri, 16 Aug 2024 16:13:25 +0000
Message-ID: <258296.c2293784657@nixpkgs.nixlore.dev>
In-Reply-To: <258296@nixpkgs.nixlore.dev>
References: <258296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258296#issuecomment-2293784657
X-GitHub-Login: dedsm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having this issue and after using all the hints from here, I noticed I was missing adding:

`${pkgs.kdePackages.kwallet-pam}/libexec/pam_kwallet_init` in my window manager startup script, after that kwallet works
