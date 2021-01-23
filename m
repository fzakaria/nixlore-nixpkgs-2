From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: add updateScript
Date: Sat, 23 Jan 2021 12:30:29 +0000
Message-ID: <110562.rc563147350@nixpkgs.nixlore.dev>
In-Reply-To: <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
References: <110562@nixpkgs.nixlore.dev> <110562.patch.57454d5d19d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110562#discussion_r563147350
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/cypress/default.nix b/pkgs/development/web/cypress/default.nix
> @@ -35,10 +36,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Fast, easy and reliable testing for anything that runs in a browser";
> +    description =
> +      "Fast, easy and reliable testing for anything that runs in a browser";

```suggestion
    description = "Fast, easy and reliable testing for anything that runs in a browser";
```
