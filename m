From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-plot: init at 1.1.12
Date: Tue, 01 Nov 2022 11:54:19 +0000
Message-ID: <198923.rc1010347724@nixpkgs.nixlore.dev>
In-Reply-To: <198923.rc1010338188@nixpkgs.nixlore.dev>
References: <198923@nixpkgs.nixlore.dev> <198923.rc1010338188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198923#discussion_r1010347724
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/json-plot/default.nix b/pkgs/applications/graphics/json-plot/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchFromGitHub,
> +  buildGoPackage,
> +}: let
> +  repo = "jp";
> +  version = "1.1.12";
> +  owner = "sgreben";
> +in
> +  buildGoPackage {

upstream does not support modules, I have opened up a change (sgreben/jp#29), but my understanding was that we should aim to mimic upstream dependency resolution as closely as possible to prevent "breaks on nix" issues?
