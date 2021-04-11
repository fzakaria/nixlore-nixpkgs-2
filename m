From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Sun, 11 Apr 2021 21:06:46 +0000
Message-ID: <118365.rc611246086@nixpkgs.nixlore.dev>
In-Reply-To: <118365.patch.1649b632894a@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev> <118365.patch.1649b632894a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#discussion_r611246086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -76,6 +81,7 @@ stdenv.mkDerivation rec {
>  
>    checkInputs = [
>      python3.pkgs.pygobject3
> +    python3.pkgs.tappy
>    ];

```suggestion
  checkInputs = (with python3.pkgs; [
    pygobject3
    tappy
  ]);
```
