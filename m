From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Fri, 03 Jun 2022 11:00:01 +0000
Message-ID: <175919.rc888842186@nixpkgs.nixlore.dev>
In-Reply-To: <175919.patch.63d86dd9d338@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.patch.63d86dd9d338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r888842186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cronsim/default.nix b/pkgs/development/python-modules/cronsim/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "2.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-nwlSAbD+y0l9jyVSVShzWeC7nC5RZRD/kAhCi3Nd9xY=";
> +  };
> +
> +  doCheck = true;

```suggestion
```
that is the default. we don't need to repeat it.
