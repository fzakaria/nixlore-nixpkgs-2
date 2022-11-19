From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 07:41:09 +0000
Message-ID: <198825.rc1027050874@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027038895@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027038895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027050874
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
> @@ -0,0 +1,88 @@
> +{ stdenv
> +, lib
> +, buildPythonPackage
> +
> +, austin ? null  # Avoid circular dependency between austin / austin-python.

(Let's dedup with the thread about $PATH lookup since this only exists as a direct consequence to it.)
