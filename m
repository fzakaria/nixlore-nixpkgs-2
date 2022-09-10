From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nil: init at unstable-2022-09-10
Date: Sat, 10 Sep 2022 06:29:57 +0000
Message-ID: <190594.rc967605590@nixpkgs.nixlore.dev>
In-Reply-To: <190594.patch.da591641de51@nixpkgs.nixlore.dev>
References: <190594@nixpkgs.nixlore.dev> <190594.patch.da591641de51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190594#discussion_r967605590
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nil/default.nix b/pkgs/development/tools/nil/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nil";
> +  version = "0.0.0-unstable-2022-09-06";
> +
> +  src = fetchFromGitHub {
> +    owner = "oxalica";
> +    repo = pname;
> +    rev = "b469b939f1ab2550cddbff1a289043c680969d84";

I just created a date tag for this.

https://github.com/oxalica/nil/releases/tag/2022-09-10
