From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tdigest: init at 2.1.1
Date: Wed, 07 Jun 2023 13:03:58 +0000
Message-ID: <236276.rc1221559995@nixpkgs.nixlore.dev>
In-Reply-To: <236276.rc1221557098@nixpkgs.nixlore.dev>
References: <236276@nixpkgs.nixlore.dev> <236276.rc1221557098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236276#discussion_r1221559995
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tdigest/default.nix b/pkgs/development/ocaml-modules/tdigest/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SGrondin";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-R1uaCN/6NiW+jdGQiflwfihaidngvaWjJM7UFyR4vxs=";
> +  };
> +
> +  buildInputs = [

I don't understand this change. As I understood it, I should try to get it to work with `buildInputs` and only use `propagatedBuildInputs` otherwise.
