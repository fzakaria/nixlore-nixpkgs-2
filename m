From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.38 -> 0.3.39
Date: Mon, 25 Oct 2021 17:37:09 +0000
Message-ID: <142865.rc735820566@nixpkgs.nixlore.dev>
In-Reply-To: <142865.rc735816195@nixpkgs.nixlore.dev>
References: <142865@nixpkgs.nixlore.dev> <142865.rc735816195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142865#discussion_r735820566
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/test-paths.nix b/pkgs/development/libraries/pipewire/test-paths.nix
> @@ -1,4 +1,4 @@
> -{ lib, runCommand, pipewire, paths-out, paths-lib, paths-out-media-session }:
> +{ lib, runCommand, package, paths-out, paths-lib, paths-nix-support }:

Right, that was apparently left over from when I tried having nix-support as its own output.
