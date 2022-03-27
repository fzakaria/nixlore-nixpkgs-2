From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Sun, 27 Mar 2022 14:30:55 +0000
Message-ID: <165871.rc835916097@nixpkgs.nixlore.dev>
In-Reply-To: <165871.patch.4e2a9675660d@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.patch.4e2a9675660d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r835916097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ionhash/default.nix b/pkgs/development/python-modules/ionhash/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.2.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-XUdWEJyQzcB757KtiOxbui9EyrBqXkHXB/cnNbDrbF0=";
> +  };
> +
> +  buildInputs = [ pytest-runner ];

```suggestion
```
