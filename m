From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq: fix path to jq
Date: Mon, 16 Nov 2020 21:27:46 +0000
Message-ID: <103737.rc524603624@nixpkgs.nixlore.dev>
In-Reply-To: <103737.rc523312953@nixpkgs.nixlore.dev>
References: <103737@nixpkgs.nixlore.dev> <103737.rc523312953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103737#discussion_r524603624
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
> @@ -27,6 +27,7 @@ buildPythonPackage rec {
>      pyyaml
>      xmltodict
>      argcomplete
> +    jq

Thanks for pointing that out! I patched the package; could you please take another look?
