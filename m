From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.9.27 -> 0.10.1
Date: Sun, 25 Jul 2021 04:38:31 +0000
Message-ID: <131415.rc676082019@nixpkgs.nixlore.dev>
In-Reply-To: <131415.patch.c39cde2537dd@nixpkgs.nixlore.dev>
References: <131415@nixpkgs.nixlore.dev> <131415.patch.c39cde2537dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131415#discussion_r676082019
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -31,15 +31,31 @@ python3Packages.buildPythonApplication rec {
>      patchShebangs .
>    '';
>  
> -  doCheck = !stdenv.isDarwin;
> +  disabledTests = [
> +    "test_loading_correctly"

Why'd this fail?
