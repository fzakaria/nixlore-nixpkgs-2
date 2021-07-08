From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.93 -> 2.13.94
Date: Thu, 08 Jul 2021 17:38:42 +0000
Message-ID: <129675.rc666395312@nixpkgs.nixlore.dev>
In-Reply-To: <129675.patch.824c83d7cee7@nixpkgs.nixlore.dev>
References: <129675@nixpkgs.nixlore.dev> <129675.patch.824c83d7cee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129675#discussion_r666395312
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -15,21 +15,13 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://fontconfig.org/release/${pname}-${version}.tar.xz";
> -    sha256 = "1850q4k80yxma5g3yxkvyv8i5a3xqzswwml8gjy3jmywx8qqd5pa";
> +    sha256 = "0g004r0bkkqz00mpm3svnnxn7d83158q0yb9ggxryizxfg5m5w55";
>    };
>  
> -  patches = [

No longer needed as it's included in the release.
