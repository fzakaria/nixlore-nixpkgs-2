From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 02 May 2022 23:33:45 +0000
Message-ID: <143134.rc863258934@nixpkgs.nixlore.dev>
In-Reply-To: <143134.patch.7b427fb074e2@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.patch.7b427fb074e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r863258934
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -0,0 +1,89 @@
> +{ stdenv
> +, lib
> +, formats
> +, nixosTests
> +, rustPlatform
> +, fetchFromGitHub
> +, runCommand

unused
