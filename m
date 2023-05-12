From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: add `wrapGAppsHook`
Date: Fri, 12 May 2023 23:08:06 +0000
Message-ID: <231527.rc1192857214@nixpkgs.nixlore.dev>
In-Reply-To: <231527.rc1192826635@nixpkgs.nixlore.dev>
References: <231527@nixpkgs.nixlore.dev> <231527.rc1192826635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231527#discussion_r1192857214
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
> @@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    wrapGAppsHook

I guess I'm supposed to do something like https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/keepassxc/default.nix#L93-L95?

Edit: pushed a change to hopefully address this.
