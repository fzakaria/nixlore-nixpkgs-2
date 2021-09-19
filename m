From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 19:28:14 +0000
Message-ID: <138519.rc711791441@nixpkgs.nixlore.dev>
In-Reply-To: <138519.rc711780154@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.rc711780154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711791441
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dontFixup = true;
> +
> +  inherit enableParallelBuilding;
> +
> +  meta = with lib; {
> +    description = "Bootstrap of the OCaml compiler.";
> +    homepage = "https://github.com/Ekdohibs/camlboot";
> +    license = licenses.mit;

Well, we're all volunteers so just your best effort :)

In general a maintainer should try to keep the packaging building so it's in the binary cache, and be the point of contact for any questions / issues that users of the package have.
