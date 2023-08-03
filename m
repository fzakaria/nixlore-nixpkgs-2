From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Thu, 03 Aug 2023 22:51:01 +0000
Message-ID: <102512.rc1283792077@nixpkgs.nixlore.dev>
In-Reply-To: <102512.rc760469925@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.rc760469925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r1283792077
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "decklink";
> +  major = "12.2";
> +  version = "${major}a12";
> +
> +  src = requireFile {
> +    name = "Blackmagic_Desktop_Video_Linux_${major}.tar.gz";
> +    url = "https://www.blackmagicdesign.com/support/download/33abc1034cd54cf99101f9acd2edd93d/Linux";
> +    sha256 = "62954a18b60d9040aa4a959dff30ac9c260218ef78d6a63cbb243788f7abc05f";

It indeed works. Thanks for the pointer, I was finally able to implement that 1.5 years later...
