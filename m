From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Sun, 07 May 2023 14:46:49 +0000
Message-ID: <207106.rc1186866140@nixpkgs.nixlore.dev>
In-Reply-To: <207106.patch.8118e3de43d2@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.patch.8118e3de43d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1186866140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -40,6 +41,11 @@ buildGoModule rec {
>          '"${lib.getBin mpv}/bin/mpv"'
>    '';
>  
> +  passthru = {
> +    tests.gonic = nixosTests.gonic;
> +    runtimeDeps = [ ffmpeg mpv ];

```suggestion
```
