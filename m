From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob: init at 0.5.3
Date: Wed, 07 Sep 2022 21:36:47 +0000
Message-ID: <189968.rc965321242@nixpkgs.nixlore.dev>
In-Reply-To: <189968.rc963429442@nixpkgs.nixlore.dev>
References: <189968@nixpkgs.nixlore.dev> <189968.rc963429442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189968#discussion_r965321242
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "bob";
> +  version = "0.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "benchkram";
> +    repo = pname;
> +    rev = "${version}";

This is still not resolved.
