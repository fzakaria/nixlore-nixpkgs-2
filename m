From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:28:29 +0000
Message-ID: <119573.rc614402990@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.fb46c46761c7@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.fb46c46761c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614402990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymdstat/default.nix b/pkgs/development/python-modules/pymdstat/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "pymdstat";
> +  version = "0.4.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1addp6c94dzqwz1pwbwms0cyy1bzid4qbsfn2s3gxzb431pkrxgy";
> +  };
> +

checkPhase, pythonImportsCheck and maintainer missing.
