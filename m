From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: use sri hash syntax
Date: Sun, 04 Dec 2022 00:51:43 +0000
Message-ID: <204343.rc1038890531@nixpkgs.nixlore.dev>
In-Reply-To: <204343.rc1038889919@nixpkgs.nixlore.dev>
References: <204343@nixpkgs.nixlore.dev> <204343.rc1038889919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204343#discussion_r1038890531
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -35,7 +35,7 @@ appimageTools.wrapType2 { # or wrapType1
>    name = "patchwork";
>    src = fetchurl {
>      url = "https://github.com/ssbc/patchwork/releases/download/v3.11.4/Patchwork-3.11.4-linux-x86_64.AppImage";
> -    sha256 = "1blsprpkvm0ws9b96gb36f0rbf8f5jgmw4x6dsb1kswr4ysf591s";
> +    hash = "sha256-1blsprpkvm0ws9b96gb36f0rbf8f5jgmw4x6dsb1kswr4ysf591s=";

yeah, I have some bandwidth and am happy to try and validate their real versions, so people can copy paste and stuff "just works"
