From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifdef: 2.6 -> 2.12
Date: Sun, 31 Jan 2021 23:30:46 +0000
Message-ID: <111275.rc567502474@nixpkgs.nixlore.dev>
In-Reply-To: <111275.rc567261566@nixpkgs.nixlore.dev>
References: <111275@nixpkgs.nixlore.dev> <111275.rc567261566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111275#discussion_r567502474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/unifdef/default.nix b/pkgs/development/tools/misc/unifdef/default.nix
> @@ -1,31 +1,23 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "unifdef-2.6";
> +  name = "unifdef-2.12";
>  
>    src = fetchurl {
> -    url    = "https://github.com/fanf2/unifdef/archive/${name}.tar.gz";
> -    sha256 = "1p5wr5ms9w8kijy9h7qs1mz36dlavdj6ngz2bks588w7a20kcqxj";
> +    url = "https://dotat.at/prog/unifdef/${name}.tar.xz";

> I have not used pname in url because it is not useful, and fewer substitutions in url seem better.

Fine by me. I am not the biggest fan of using pname everywhere, either.

> I can not think of this as actually necessary rather than as the best practice.

Most review comments I write are more best practice than fixing hard errors.
