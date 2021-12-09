From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfstream: init at 6.3.5
Date: Thu, 09 Dec 2021 07:12:39 +0000
Message-ID: <149603.rc765484347@nixpkgs.nixlore.dev>
In-Reply-To: <149603.patch.4ec659ea3994@nixpkgs.nixlore.dev>
References: <149603@nixpkgs.nixlore.dev> <149603.patch.4ec659ea3994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149603#discussion_r765484347
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nfstream/default.nix b/pkgs/development/python-modules/nfstream/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, psutil
> +, numpy
> +, dpkt
> +, cffi
> +, pandas
> +}:
> +
> +buildPythonApplication rec {

Applications are not meant to be located within `python-modules`

Please look at awscli as an example  of a python application
