From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerpn: init at unstable-2023-06-08
Date: Fri, 09 Jun 2023 12:49:55 +0000
Message-ID: <236761.rc1224260419@nixpkgs.nixlore.dev>
In-Reply-To: <236761.patch.fc4f4ab96721@nixpkgs.nixlore.dev>
References: <236761@nixpkgs.nixlore.dev> <236761.patch.fc4f4ab96721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236761#discussion_r1224260419
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lerpn/default.nix b/pkgs/tools/misc/lerpn/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "lerpn";
> +  version = "unstable-2023-06-09";
> +
> +  src = fetchFromGitea {
> +    domain = "gitea.alexisvl.rocks";
> +    owner = "alexisvl";
> +    repo = pname;
> +    rev = "b65e56cfbbb38f8200e7b0c18b3a585ae768c6e2";

I also bumped it, there was a bugfix upstream.

Rebuilds on {aarch64,x86_64}-linux.
