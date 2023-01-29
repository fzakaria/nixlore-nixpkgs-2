From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-gamesdk: init at 3.2.1
Date: Sun, 29 Jan 2023 07:55:16 +0000
Message-ID: <213321.rc1089891216@nixpkgs.nixlore.dev>
In-Reply-To: <213321.patch.407b029dde2f@nixpkgs.nixlore.dev>
References: <213321@nixpkgs.nixlore.dev> <213321.patch.407b029dde2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213321#discussion_r1089891216
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, pkg-config
> +, autoPatchelfHook
> +}:
> +
> +in stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
