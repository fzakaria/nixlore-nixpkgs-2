From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: Move all wrappings to a single wrapper Nix function
Date: Sat, 23 May 2020 15:38:21 +0000
Message-ID: <88620.rc429556115@nixpkgs.nixlore.dev>
In-Reply-To: <88620.patch.f93918bdc387@nixpkgs.nixlore.dev>
References: <88620@nixpkgs.nixlore.dev> <88620.patch.f93918bdc387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88620#discussion_r429556115
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -112,6 +110,21 @@ in stdenv.mkDerivation rec {
>      patchShebangs ./TOOLS/
>    '';
>  
> +  passthru = {
> +    # For the wrapper to know the luaEnv used in the build
> +    inherit
> +    luaEnv
> +    # lua.version is also consulted in the wrapper

```suggestion
```
