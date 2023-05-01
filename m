From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 07:07:20 +0000
Message-ID: <229204.rc1181430540@nixpkgs.nixlore.dev>
In-Reply-To: <229204.patch.4a668372c1b3@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev> <229204.patch.4a668372c1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204#discussion_r1181430540
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -64,7 +64,7 @@ buildPythonPackage rec {
>      alabaster
>      docutils
>      imagesize
> -    jinja2
> +    (jinja2.override { enableDocumentation = false; })

same, probably needs a comment alongside.
