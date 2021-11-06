From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrmvtransport: rename from PyRMVtransport
Date: Sat, 06 Nov 2021 23:31:03 +0000
Message-ID: <144932.rc744179881@nixpkgs.nixlore.dev>
In-Reply-To: <144932@nixpkgs.nixlore.dev>
References: <144932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144932#discussion_r744179881
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -67,9 +67,10 @@ mapAliases ({
>    prompt_toolkit = prompt-toolkit; # added 2021-07-22
>    pylibgen = throw "pylibgen is unmaintained upstreamed, and removed from nixpkgs"; # added 2020-06-20
>    pymssql = throw "pymssql has been abandoned upstream."; # added 2020-05-04
> +  PyRMVtransport = pyrmvtransport; # added 2021-11-06

Let's not add an alias. Home Assistant was its only consumer.
