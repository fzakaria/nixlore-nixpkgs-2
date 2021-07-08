From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.93 -> 2.13.94
Date: Thu, 08 Jul 2021 22:45:08 +0000
Message-ID: <129675.rc666563151@nixpkgs.nixlore.dev>
In-Reply-To: <129675.patch.824c83d7cee7@nixpkgs.nixlore.dev>
References: <129675@nixpkgs.nixlore.dev> <129675.patch.824c83d7cee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129675#discussion_r666563151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -15,21 +15,13 @@
> [...]
>      url = "http://fontconfig.org/release/${pname}-${version}.tar.xz";
> -    sha256 = "1850q4k80yxma5g3yxkvyv8i5a3xqzswwml8gjy3jmywx8qqd5pa";
> +    sha256 = "0g004r0bkkqz00mpm3svnnxn7d83158q0yb9ggxryizxfg5m5w55";
>    };
>  
> -  patches = [
> -    # Fix build with no docbook2html.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
