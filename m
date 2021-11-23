From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.detect-secrets: fix several disabled tests and build on darwin
Date: Tue, 23 Nov 2021 20:27:28 +0000
Message-ID: <147155.rc755479483@nixpkgs.nixlore.dev>
In-Reply-To: <147155.rc755456070@nixpkgs.nixlore.dev>
References: <147155@nixpkgs.nixlore.dev> <147155.rc755456070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147155#discussion_r755479483
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
> @@ -36,6 +38,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      responses
>      unidiff
> +    pkgs.gitMinimal

I followed the manual using `pkgs`: https://nixos.org/manual/nixpkgs/unstable/#handling-dependencies
