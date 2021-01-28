From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New commander x16 emulator
Date: Thu, 28 Jan 2021 14:11:45 +0000
Message-ID: <111000.rc566123137@nixpkgs.nixlore.dev>
In-Reply-To: <111000.patch.c20c774ce0f3@nixpkgs.nixlore.dev>
References: <111000@nixpkgs.nixlore.dev> <111000.patch.c20c774ce0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111000#discussion_r566123137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/commander-x16/rom.nix b/pkgs/misc/emulators/commander-x16/rom.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, lib
> +, fetchFromGitHub

```suggestion
{ stdenv
, lib
, fetchFromGitHub
```
