From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python39Packages.ruamel: adopt
Date: Tue, 02 Nov 2021 05:39:49 +0000
Message-ID: <144160.rc740733396@nixpkgs.nixlore.dev>
In-Reply-To: <144160.patch.b592957ea148@nixpkgs.nixlore.dev>
References: <144160@nixpkgs.nixlore.dev> <144160.patch.b592957ea148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144160#discussion_r740733396
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -79,6 +79,10 @@ mapAliases ({
>    qasm2image = throw "qasm2image is no longer maintained (since November 2018), and is not compatible with the latest pythonPackages.qiskit versions."; # added 2020-12-09
>    requests_toolbelt = requests-toolbelt; # added 2017-09-26
>    rotate-backups = throw "rotate-backups was removed in favor of the top-level rotate-backups"; # added 2021-07-01
> +  ruamel_base = ruamel-base; # added 2021-11-01
> +  ruamel_ordereddict = ruamel-ordereddict; # added 2021-11-01

This seems to only exist in the python2 package set.
