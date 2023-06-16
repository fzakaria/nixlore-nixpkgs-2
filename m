From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libretranslate: init at 1.3.11
Date: Fri, 16 Jun 2023 11:39:20 +0000
Message-ID: <228563.rc1232135527@nixpkgs.nixlore.dev>
In-Reply-To: <228563.patch.0d370f3e8b04@nixpkgs.nixlore.dev>
References: <228563@nixpkgs.nixlore.dev> <228563.patch.0d370f3e8b04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228563#discussion_r1232135527
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/morfessor/default.nix b/pkgs/development/python-modules/morfessor/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "bb3beac234341724c5f640f65803071f62373a50dba854d5a398567f9aefbab2";
> +  };
> +
> +  pythonImportsCheck = [ "morfessor" ];
> +

Set up an explicit test phase here.

> Morfessor> WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
