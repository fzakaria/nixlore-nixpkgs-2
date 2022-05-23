From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-drawio-exporter: init at 0.8.0
Date: Mon, 23 May 2022 07:48:32 +0000
Message-ID: <173730.rc879124694@nixpkgs.nixlore.dev>
In-Reply-To: <173730.rc878183516@nixpkgs.nixlore.dev>
References: <173730@nixpkgs.nixlore.dev> <173730.rc878183516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173730#discussion_r879124694
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix b/pkgs/development/python-modules/mkdocs-drawio-exporter/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-b079XmbZIZvIiCInwv4S+lqOnLpzZVKZP69eYQWVahA=";
> +  };
> +
> +  propagatedBuildInputs = [ mkdocs ];

Ok thank you. please squash that commit into your init-pkg commit and then it looks like good to go.
