From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmu: init at 1.0.3
Date: Sun, 03 Oct 2021 01:34:31 +0000
Message-ID: <140185.rc720752341@nixpkgs.nixlore.dev>
In-Reply-To: <140185.rc720740538@nixpkgs.nixlore.dev>
References: <140185@nixpkgs.nixlore.dev> <140185.rc720740538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140185#discussion_r720752341
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -59,6 +59,7 @@ mapAliases ({
>    prompt_toolkit = prompt-toolkit;
>    pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
>    pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
> +  pysmu = libsmu; # added 2021-09-19

ok, removed alias, named the python package `pysmu` instead
(it seems to be the main way upstream refers to it and uses `from pysmu import *`, though annoyingly they also refer to the package as "libsmu with python bindings" and "libpysmu")
