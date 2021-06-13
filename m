From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sha: 1.13 -> 1.14
Date: Sun, 13 Jun 2021 13:28:34 +0000
Message-ID: <125880.rc650526970@nixpkgs.nixlore.dev>
In-Reply-To: <125880.patch.eb80f176c788@nixpkgs.nixlore.dev>
References: <125880@nixpkgs.nixlore.dev> <125880.patch.eb80f176c788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125880#discussion_r650526970
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sha/default.nix b/pkgs/development/ocaml-modules/sha/default.nix
> @@ -1,28 +1,29 @@
> [...]
>      url = "https://github.com/djs55/ocaml-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
> -    sha256 = "00z2s4fsv9i1h09rj5dy3nd9hhcn79b75sn2ljj5wihlf4y4g304";
> +    sha256 = "114vydrfdp7fayigvgk3ckiby0kh4n49c1j53v8k40gk6nzm3l19";
>    };
>  
> +  useDune2 = true;
> +
> +  buildInputs = [

```suggestion
  propagatedBuildInputs = [
```
