From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] m4: build offline documentation
Date: Fri, 17 Jun 2022 11:54:36 +0000
Message-ID: <172225.rc900047132@nixpkgs.nixlore.dev>
In-Reply-To: <172225.patch.d2c0701f5017@nixpkgs.nixlore.dev>
References: <172225@nixpkgs.nixlore.dev> <172225.patch.d2c0701f5017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172225#discussion_r900047132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -1,19 +1,36 @@
> [...]
> +
> +    installPhase = ''
> +      cp ./m4.html $out
> +    '';
> +  };
> +
> +in stdenv.mkDerivation rec {
> +  inherit src version documentation;

```suggestion
  inherit src version;
```
