From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npush: init at 0.7
Date: Tue, 18 Jan 2022 23:13:35 +0000
Message-ID: <155501.rc787224832@nixpkgs.nixlore.dev>
In-Reply-To: <155501.patch.78c338cb1006@nixpkgs.nixlore.dev>
References: <155501@nixpkgs.nixlore.dev> <155501.patch.78c338cb1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155501#discussion_r787224832
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/npush/default.nix b/pkgs/games/npush/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "npush";
> +  version = "0.7";
> +
> +  src = fetchurl {
> +    url = "https://downloads.sourceforge.net/project/npush/${pname}/${version}/${pname}-${version}.tgz";

```suggestion
    url = "mirror://sourceforge/project/npush/npush/${version}/npush-${version}.tgz";
```
