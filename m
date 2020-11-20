From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lambda-delta: init at 0.98.3
Date: Fri, 20 Nov 2020 00:08:57 +0000
Message-ID: <104276.rc527286316@nixpkgs.nixlore.dev>
In-Reply-To: <104276.patch.07d2079c1a30@nixpkgs.nixlore.dev>
References: <104276@nixpkgs.nixlore.dev> <104276.patch.07d2079c1a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104276#discussion_r527286316
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/lambda-delta/default.nix b/pkgs/misc/emulators/lambda-delta/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config, SDL2 }:

`lib` isn't used.
