From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Sat, 18 Mar 2023 15:33:41 +0000
Message-ID: <220310.rc1141036442@nixpkgs.nixlore.dev>
In-Reply-To: <220310.patch.65c38742c19c@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev> <220310.patch.65c38742c19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#discussion_r1141036442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -106,7 +106,7 @@ let
>          import ../qtModule.nix
>          {
>            inherit perl;
> -          inherit lib;
> +          inherit lib stdenv buildPackages;

```suggestion
          inherit perl lib stdenv buildPackages;
```
