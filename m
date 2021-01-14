From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3hires: init at 2020-05-07
Date: Thu, 14 Jan 2021 06:54:42 +0000
Message-ID: <109315.rc557077241@nixpkgs.nixlore.dev>
In-Reply-To: <109315.patch.cef94edcf8cc@nixpkgs.nixlore.dev>
References: <109315@nixpkgs.nixlore.dev> <109315.patch.cef94edcf8cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109315#discussion_r557077241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quake3/content/hires.nix b/pkgs/games/quake3/content/hires.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchzip }:

```suggestion
{ stdenv, lib, fetchzip }:
```
