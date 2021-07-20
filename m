From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade pudb
Date: Tue, 20 Jul 2021 20:42:36 +0000
Message-ID: <130842.rc673478009@nixpkgs.nixlore.dev>
In-Reply-To: <130842.rc673474412@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev> <130842.rc673474412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842#discussion_r673478009
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -22,9 +24,12 @@ buildPythonPackage rec {
> [...]
> +  # Therefore disable the tests for now.
>    doCheck = false;
>  
> +  pythonImportsCheck = [ "jedi" ];
> +
>    meta = with lib; {
>      homepage = "https://github.com/davidhalter/jedi";
>      description = "An autocompletion tool for Python that can be used for text editors";

Yes I do want to add myself as a maintainer - will do that!
