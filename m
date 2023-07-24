From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorflow: mark as broken
Date: Mon, 24 Jul 2023 07:01:11 +0000
Message-ID: <244660.rc1271831476@nixpkgs.nixlore.dev>
In-Reply-To: <244660.patch.caaace4918cf@nixpkgs.nixlore.dev>
References: <244660@nixpkgs.nixlore.dev> <244660.patch.caaace4918cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244660#discussion_r1271831476
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -43,8 +43,8 @@ let
>    # 2. Normal C++ files should be compiled with the same toolchain,
>    #    to avoid potential weird dynamic linkage errors at runtime.
>    #    This may not be necessary though
> -  #
>    # Toolchain for Darwin:
> +  #

why is this change included?
