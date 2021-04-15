From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:28:09 +0000
Message-ID: <119573.rc614402828@nixpkgs.nixlore.dev>
In-Reply-To: <119573.r637143765@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.r637143765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614402828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3nvml/default.nix b/pkgs/development/python-modules/py3nvml/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.2.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jyplsmj85alwzypnd1iy40hg88p6zv6aw80lamq2sqkay5nqhcq";
> +  };
> +
> +  buildInputs = [ xmltodict ];

checkPhase and pythonImportsCheck missing.
