From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 14 Mar 2023 17:35:36 +0000
Message-ID: <217229.rc1135962174@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1134679627@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1134679627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1135962174
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/buildZigmodPackage.nix b/pkgs/development/tools/zigmod/buildZigmodPackage.nix
> @@ -0,0 +1,76 @@
> [...]
> +  ''
> +, fetchOutputHash
> +, meta ? { }
> +, nativeBuildInputs ? [ ]
> +, pname
> +, postUnpack ? ""
> +, src
> +, version

Switched to the @-pattern for the output derivation.
