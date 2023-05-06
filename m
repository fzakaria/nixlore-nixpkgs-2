From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rome: init at 12.1.0
Date: Sat, 06 May 2023 18:48:36 +0000
Message-ID: <205414.rc1186733201@nixpkgs.nixlore.dev>
In-Reply-To: <205414.rc1170499659@nixpkgs.nixlore.dev>
References: <205414@nixpkgs.nixlore.dev> <205414.rc1170499659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205414#discussion_r1186733201
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rome/default.nix b/pkgs/development/tools/rome/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, fetchFromGitHub
> +, stdenv
> +, Security
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rome";
> +  version = "11.0.0";

Yes, two tests still fail.
