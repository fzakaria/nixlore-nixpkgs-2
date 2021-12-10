From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nfstream: init at 6.3.5
Date: Fri, 10 Dec 2021 08:08:50 +0000
Message-ID: <149603.rc766457480@nixpkgs.nixlore.dev>
In-Reply-To: <149603.rc765484347@nixpkgs.nixlore.dev>
References: <149603@nixpkgs.nixlore.dev> <149603.rc765484347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149603#discussion_r766457480
X-GitHub-Login: heph2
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

Uhm Sorry. I forgot to change from 'buildPythonApplication' to 'buildPythonPackage'
