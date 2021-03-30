From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytenable: init at 1.2.8
Date: Tue, 30 Mar 2021 05:13:53 +0000
Message-ID: <117898.rc603786920@nixpkgs.nixlore.dev>
In-Reply-To: <117898.patch.8097935ebdf8@nixpkgs.nixlore.dev>
References: <117898@nixpkgs.nixlore.dev> <117898.patch.8097935ebdf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117898#discussion_r603786920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    defusedxml
> +    marshmallow
> +    python-box
> +    python-dateutil
> +    requests
> +    requests-pkcs12
> +    restfly
> +    semver

the python packages should go into propagatedBuildInputs
