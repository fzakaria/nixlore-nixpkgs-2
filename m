From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Python package set bootstrap update
Date: Wed, 17 May 2023 17:41:15 +0000
Message-ID: <232451.rc1196863538@nixpkgs.nixlore.dev>
In-Reply-To: <232451.patch.61836dc6e23a@nixpkgs.nixlore.dev>
References: <232451@nixpkgs.nixlore.dev> <232451.patch.61836dc6e23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232451#discussion_r1196863538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flit/default.nix b/pkgs/development/python-modules/flit/default.nix
> @@ -25,6 +25,7 @@ buildPythonPackage rec {
>      repo = "flit";
>      rev = version;
>      hash = "sha256-iXf9K/xI4u+dDV0Zf6S08nbws4NqycrTEW0B8/qCjQc=";
> +    name = "${pname}-${version}-source";

I just tried it locally and that does not change the hash which is really surprising to me because I always thought it did. Only the store path changed.
