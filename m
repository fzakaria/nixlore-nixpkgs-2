From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] Quake: init 0.3.0
Date: Tue, 28 Dec 2021 16:18:08 +0000
Message-ID: <152457.rc775981673@nixpkgs.nixlore.dev>
In-Reply-To: <152457.rc775975666@nixpkgs.nixlore.dev>
References: <152457@nixpkgs.nixlore.dev> <152457.rc775975666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152457#discussion_r775981673
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inherd-quake/default.nix b/pkgs/applications/misc/inherd-quake/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, openssl
> +, stdenv
> +, CoreServices
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "quake";

Thanks for noticing! I will send a PR to fix this later. Edit: #152530
