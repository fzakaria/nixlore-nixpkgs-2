From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: init at 1.11.1
Date: Sun, 05 Dec 2021 00:11:41 +0000
Message-ID: <148646.rc762492968@nixpkgs.nixlore.dev>
In-Reply-To: <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
References: <148646@nixpkgs.nixlore.dev> <148646.patch.baec7570ba9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148646#discussion_r762492968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/imhex/default.nix b/pkgs/tools/security/imhex/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Hexviewer";
> +    longDescription = ''
> +      A Hex Editor for Reverse Engineers, Programmers
> +      and people who value their retinas when working at 3 AM.
> +    '';

```suggestion
    description = "Hex Editor for Reverse Engineers, Programmers and people who value their retinas when working at 3 AM";
```
The program name is not a proper description. Also the long one is short enough to be the normal one.
