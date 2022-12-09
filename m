From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 1.4.2 -> 1.4.3
Date: Fri, 09 Dec 2022 08:13:32 +0000
Message-ID: <198551.rc1044190223@nixpkgs.nixlore.dev>
In-Reply-To: <198551.patch.6459f8f88f36@nixpkgs.nixlore.dev>
References: <198551@nixpkgs.nixlore.dev> <198551.patch.6459f8f88f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198551#discussion_r1044190223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
> @@ -7,24 +7,16 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-HkDgWwHoRWCNtWyfP4sj3veEd+KT5J7yL4J4Z/hJcrE=";
> +    sha256 = "sha256-R+dHYG0DBI1uo+yF/pxoTv/V9WSfph043bH6erZjeCE=";
>    };
>  
> -  patches = [
> -    # Fix clang configuration; remove with next release
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
