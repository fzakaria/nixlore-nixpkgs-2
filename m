From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mprocs: init at 0.2.2
Date: Mon, 23 May 2022 13:36:51 +0000
Message-ID: <174096.rc879466685@nixpkgs.nixlore.dev>
In-Reply-To: <174096.patch.22e0c737ad48@nixpkgs.nixlore.dev>
References: <174096@nixpkgs.nixlore.dev> <174096.patch.22e0c737ad48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174096#discussion_r879466685
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mprocs/default.nix b/pkgs/tools/misc/mprocs/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-9wac2jlh8MLggcYuEHVUPYPjhfzGN+4o1XT8B9pj4f8=";
> +  };
> +
> +  cargoSha256 = "sha256-vGhoM5VMJO+ppLk8DetNZ8UteU6ifdtRe1HNJ0dSB+0=";
> +
> +  meta = with lib; {
> +    description = "mprocs runs multiple commands in parallel and shows output of each command separately.";


- `meta.description` should:
  - Be capitalized.
  - Not start with the package name.
  - Not have a period at the end.

Check https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
