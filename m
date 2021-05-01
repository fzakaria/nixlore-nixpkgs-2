From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 2019-08-26 -> v3.0.5
Date: Sat, 01 May 2021 11:37:17 +0000
Message-ID: <121266.rc624497439@nixpkgs.nixlore.dev>
In-Reply-To: <121266.rc624163910@nixpkgs.nixlore.dev>
References: <121266@nixpkgs.nixlore.dev> <121266.rc624163910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121266#discussion_r624497439
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "3.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "tuxedocomputers";
>      repo = "tuxedo-keyboard";
> -    rev = "d65e76e84cfd8169591fc2a0a7c9219fa19da1b5";
> -    sha256 = "1s48qpwybwh5pwqas2d1v2a7x4r97sm4hr9i4902r1d7h384bv17";
> +    rev = "${version}";

:facepalm: thanks! :)
