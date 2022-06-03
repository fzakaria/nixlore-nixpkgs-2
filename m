From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Fri, 03 Jun 2022 17:32:21 +0000
Message-ID: <175358.rc889188489@nixpkgs.nixlore.dev>
In-Reply-To: <175358.rc885071956@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev> <175358.rc885071956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#discussion_r889188489
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "filecheck";
> +  version = "0.0.22";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Ae4ye2t0LO0v2eRDGdLXBqRXPl4O5yYZONDeFqd+XAY=";
> +  };
> +

I would strongly prefer not to, the github repo also uses poetry instead of setuptools.
