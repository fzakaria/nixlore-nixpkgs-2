From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctrlr: init at 6.0.36
Date: Thu, 26 Nov 2020 17:51:55 +0000
Message-ID: <105047.rc531170552@nixpkgs.nixlore.dev>
In-Reply-To: <105047.patch.f91b36c911ce@nixpkgs.nixlore.dev>
References: <105047@nixpkgs.nixlore.dev> <105047.patch.f91b36c911ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105047#discussion_r531170552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, alsaLib, curl, freetype, zenity

```suggestion
{ stdenv, fetchFromGitHub, pkg-config, alsaLib, curl, freetype, zenity
```
