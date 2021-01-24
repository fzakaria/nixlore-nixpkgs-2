From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 12:14:02 +0000
Message-ID: <110512.rc563283212@nixpkgs.nixlore.dev>
In-Reply-To: <110512.patch.226299e1a2e8@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.patch.226299e1a2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r563283212
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -8,10 +8,14 @@ let
>        inherit Agda self;
>        inherit (pkgs.haskellPackages) ghcWithPackages;
>      }) withPackages mkDerivation;
> -  in {
> +  in rec {

```suggestion
  in {
```
