From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 19:16:00 +0000
Message-ID: <138519.rc711790045@nixpkgs.nixlore.dev>
In-Reply-To: <138519.rc711771959@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.rc711771959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711790045
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "JFj9C1HqHpUgbq6cFvIfd6mOPy67s2C9ZPWMqsrB4d0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ guile ];
> +
> +  postPatch = ''
> +    patchShebangs compile_ocamlc.sh

oh, from your comment I assumed there was a difference between the "hook" and the "phase" `postPatch`, but I realize they are actually the same?
