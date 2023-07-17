From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop: init at 0.1.0
Date: Mon, 17 Jul 2023 15:03:41 +0000
Message-ID: <243973.rc1265505482@nixpkgs.nixlore.dev>
In-Reply-To: <243973.patch.d8d751233834@nixpkgs.nixlore.dev>
References: <243973@nixpkgs.nixlore.dev> <243973.patch.d8d751233834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243973#discussion_r1265505482
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pop/default.nix b/pkgs/applications/misc/pop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "pop";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "charmbracelet";
> +    repo = pname;

Use an explicit `repo = "pop"` instead.
