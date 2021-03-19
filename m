From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Fri, 19 Mar 2021 16:14:41 +0000
Message-ID: <115729.rc597805732@nixpkgs.nixlore.dev>
In-Reply-To: <115729.patch.cd299365778d@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev> <115729.patch.cd299365778d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#discussion_r597805732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmigemo/default.nix b/pkgs/development/python-modules/cmigemo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.1.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "09j68kvcskav2cqb7pj12caksmj4wh2lhjp0csq00xpn0wqal4vk";
> +  };
> +
> +  propagatedBuildInputs = [ six cmigemo ];

Is the python package linked against cmigemo or does it requires an executable from it?
