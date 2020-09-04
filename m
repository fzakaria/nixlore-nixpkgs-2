From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.2 -> 0.27.3
Date: Fri, 04 Sep 2020 21:30:14 +0000
Message-ID: <96648.rc483851221@nixpkgs.nixlore.dev>
In-Reply-To: <96648.patch.b181edb32282@nixpkgs.nixlore.dev>
References: <96648@nixpkgs.nixlore.dev> <96648.patch.b181edb32282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96648#discussion_r483851221
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -15,22 +15,21 @@
> [...]
> -    sha256 = "0n8il52yzbmvbkryrl8waz7hd9a2fdkw8zsrmhyh63jlvmmc31gf";
> +    sha256 = "0d294yhcdw8ziybyd4rp5hzwknzik2sm0cz60ff7fljacv75bjpy";
>    };
>  
>    patches = [
> -    # included in next release
> +    # Fix aarch64 build
>      (fetchpatch {

Could you also link the pull request in a comment for easier triage in the future?
