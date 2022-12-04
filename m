From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zinc: init at version 0.3.5
Date: Sun, 04 Dec 2022 21:43:52 +0000
Message-ID: <202764.rc1039034725@nixpkgs.nixlore.dev>
In-Reply-To: <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev> <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764#discussion_r1039034725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  #   git clone zinc
> +  #   cd zinc/web
> +  #   node2nix -l ./package-lock.json -d
> +  #   cp *.nix ~/Dev/custom-nixpkgs/zinc/web/
> +  web = stdenv.mkDerivation {
> +    pname = "${pname}-web";
> +    inherit src version;
> +    buildInputs = [pkgs.nodejs-18_x];

```suggestion
    buildInputs = [ nodejs-18_x ];
```
