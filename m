From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-connect-go: init at 0.1.1
Date: Thu, 07 Jul 2022 17:54:29 +0000
Message-ID: <180556.rc916140732@nixpkgs.nixlore.dev>
In-Reply-To: <180556.patch.a508339bc649@nixpkgs.nixlore.dev>
References: <180556@nixpkgs.nixlore.dev> <180556.patch.a508339bc649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180556#discussion_r916140732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-connect-go/default.nix b/pkgs/development/tools/protoc-gen-connect-go/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGo118Module, fetchFromGitHub }:
> +
> +buildGo118Module rec {

Please move this to top-level so that it can be easily removed when bumping the default go to 1.18.
