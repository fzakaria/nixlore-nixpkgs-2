From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nc_dnsapi: init at 0.1.5
Date: Wed, 19 Oct 2022 13:49:23 +0000
Message-ID: <195925.rc999482034@nixpkgs.nixlore.dev>
In-Reply-To: <195925.r1147614551@nixpkgs.nixlore.dev>
References: <195925@nixpkgs.nixlore.dev> <195925.r1147614551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195925#discussion_r999482034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nc_dnsapi/default.nix b/pkgs/development/python-modules/nc_dnsapi/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-1fvzr3e0ZAbSDOovhLz5GHJCS6l+K89fbYHoaWxO9cA=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +

```suggestion

  # no tests
  doCheck = false;

```
