From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.{shiboken,pyside}6: init at 6.5.0
Date: Wed, 10 May 2023 11:54:41 +0000
Message-ID: <230986.rc1189795666@nixpkgs.nixlore.dev>
In-Reply-To: <230986.patch.5ba0f1ea90b0@nixpkgs.nixlore.dev>
References: <230986@nixpkgs.nixlore.dev> <230986.patch.5ba0f1ea90b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230986#discussion_r1189795666
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ] ++ lib.optionals stdenv.isLinux [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    llvmPackages.llvm
> +    llvmPackages.libclang
> +    python

Also for `python` here. Otherwise, LGTM.
