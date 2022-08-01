From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-tools: fix build
Date: Mon, 01 Aug 2022 10:20:34 +0000
Message-ID: <184326.rc934371983@nixpkgs.nixlore.dev>
In-Reply-To: <184326.patch.a63e6aa5d784@nixpkgs.nixlore.dev>
References: <184326@nixpkgs.nixlore.dev> <184326.patch.a63e6aa5d784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184326#discussion_r934371983
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
> @@ -25,11 +26,14 @@ buildPythonPackage rec {
>      hash = "sha256-Oeiu5GVEbgInjYDb69QyXR3YYzJI9DITxzol9Y59ilU=";
>    };
>  
> +  patches = [ ./fix-setup-py-bad-syntax-detection.patch ];

Can you add a comment with a link to the upstream issue? It helps future maintainers quickly find out the context and know if the patch is still applicable.
