From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 06:12:39 +0000
Message-ID: <139755.rc719087204@nixpkgs.nixlore.dev>
In-Reply-To: <139755.patch.3ac689e0b46f@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.patch.3ac689e0b46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719087204
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rdbg/default.nix b/pkgs/development/ocaml-modules/rdbg/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    ocaml
> +    findlib
> +    ledit
> +    num
> +    lutils

The `lutils` library should be propagated.
