From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Sun, 02 Oct 2022 11:32:55 +0000
Message-ID: <193995.rc985224677@nixpkgs.nixlore.dev>
In-Reply-To: <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev> <193995.patch.49eee631f4fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#discussion_r985224677
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kns/default.nix b/pkgs/applications/networking/cluster/kns/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC, lib, fetchFromGitHub, bash }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "kns";
> +  version = "50b6370c88136a580599c913f0fae2cb24981dc1";

Versions without specific upstream releases should be named like `unstable-YYYY-MM-DD`. 

https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
