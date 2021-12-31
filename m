From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepdish: init at 0.3.7
Date: Fri, 31 Dec 2021 19:35:50 +0000
Message-ID: <152970.rc777048759@nixpkgs.nixlore.dev>
In-Reply-To: <152970.patch.b5c80e3a2c91@nixpkgs.nixlore.dev>
References: <152970@nixpkgs.nixlore.dev> <152970.patch.b5c80e3a2c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152970#discussion_r777048759
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepdish/default.nix b/pkgs/development/python-modules/deepdish/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "deepdish"
> +  ];
> +
> +  # checkInputs = [
> +  #   pandas
> +  # ];
> +
> +  # The tests are broken: `ModuleNotFoundError: No module named 'deepdish.six.conf'`

please create an upstream issue
