From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OMPython: OpenModelica interface for Python
Date: Thu, 12 Aug 2021 09:48:51 +0000
Message-ID: <131504.rc687560980@nixpkgs.nixlore.dev>
In-Reply-To: <131504.patch.cb80c167e877@nixpkgs.nixlore.dev>
References: <131504@nixpkgs.nixlore.dev> <131504.patch.cb80c167e877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131504#discussion_r687560980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ompython/default.nix b/pkgs/development/python-modules/ompython/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6ff325723db358f96d64d1c0621ca2fd8b3cd41c1a6dfe122b761facafa05c8c";
> +  };
> +
> +  propagatedBuildInputs = [ numpy future pyparsing psutil pyzmq ];
> +

Missing checkInputs and pythonImportsCheck.
