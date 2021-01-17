From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mimic: init at 0.0.1
Date: Sun, 17 Jan 2021 20:59:57 +0000
Message-ID: <109436.rc559237617@nixpkgs.nixlore.dev>
In-Reply-To: <109436.patch.eb41814b0b05@nixpkgs.nixlore.dev>
References: <109436@nixpkgs.nixlore.dev> <109436.patch.eb41814b0b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109436#discussion_r559237617
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mimic/default.nix b/pkgs/development/ocaml-modules/mimic/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  # don't install changelogs for other packages
> +  postPatch = ''
> +    rm -f CHANGES.md CHANGES.carton.md
> +  '';
> +
> +  propagatedBuildInputs = [
> +    hmap

Is `hmap` needed? It seems that it must not be propagated.
