From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Tue, 13 Jun 2023 16:07:33 +0000
Message-ID: <235466.rc1228381892@nixpkgs.nixlore.dev>
In-Reply-To: <235466.patch.f3dde5bf8cbd@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev> <235466.patch.f3dde5bf8cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#discussion_r1228381892
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/update.sh b/pkgs/tools/security/semgrep/update.sh
> @@ -50,43 +50,54 @@ fetchgithub() {
> [...]
> +  pname = \"semgrep\";
> +  version = \"$VERSION\";
> +  format = \"wheel\";
> +  dist = python;
> +  python = \"cp37.cp38.cp39.py37.py38.py39\";
> +  platform = \"$PLATFORM\";
> +}
> +"

I believe you need to add it to the `nix-shell` list of packages?
