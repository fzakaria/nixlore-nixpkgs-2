From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volta: init at 1.1.1
Date: Sat, 03 Jun 2023 09:17:20 +0000
Message-ID: <217233.rc1215366477@nixpkgs.nixlore.dev>
In-Reply-To: <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
References: <217233@nixpkgs.nixlore.dev> <217233.patch.7921cbe15b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217233#discussion_r1215366477
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/volta/default.nix b/pkgs/development/tools/volta/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "volta";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "volta-cli";
> +    repo = pname;

Use the name of the repo instead of a variable.
