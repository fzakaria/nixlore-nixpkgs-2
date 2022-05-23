From: "snpschaaf" <snpschaaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-drawio-exporter: init at 0.8.0
Date: Mon, 23 May 2022 07:45:23 +0000
Message-ID: <173730.rc879121825@nixpkgs.nixlore.dev>
In-Reply-To: <173730.rc878183516@nixpkgs.nixlore.dev>
References: <173730@nixpkgs.nixlore.dev> <173730.rc878183516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173730#discussion_r879121825
X-GitHub-Login: snpschaaf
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

Makes sense - adopted your suggestion with commit ~[6c831aa](https://github.com/NixOS/nixpkgs/pull/173730/commits/6c831aa8471072dd95a40bf7f74970f4609fd25f)~ [3d16249](https://github.com/NixOS/nixpkgs/pull/173730/commits/3d162497370cae2a8dd62eb644a81d6630b0cf71).
