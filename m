From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.barcodenumber: init at 0.5.0
Date: Sat, 22 Jul 2023 18:13:21 +0000
Message-ID: <242577.rc1271327885@nixpkgs.nixlore.dev>
In-Reply-To: <242577.patch.12d03eed2a43@nixpkgs.nixlore.dev>
References: <242577@nixpkgs.nixlore.dev> <242577.patch.12d03eed2a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242577#discussion_r1271327885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/barcodenumber/default.nix b/pkgs/development/python-modules/barcodenumber/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, python-stdnum
> +}:
> +buildPythonPackage rec {
> +  pname = "barcodenumber";
> +  version = "0.5.0";
> +  format = "wheel";
> +
> +  # Bitbucket repo is no longer public or does no longer exist

not a great sign, maybe a fork like https://gitlab.com/rubdos/python3-barcodenumber could help? didn't look into the details myself.
