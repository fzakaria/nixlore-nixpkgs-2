From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devtools: init at 0.6.1
Date: Wed, 14 Jul 2021 01:08:51 +0000
Message-ID: <129898.rc669208656@nixpkgs.nixlore.dev>
In-Reply-To: <129898.patch.f3cb27405c3a@nixpkgs.nixlore.dev>
References: <129898@nixpkgs.nixlore.dev> <129898.patch.f3cb27405c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129898#discussion_r669208656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "python-${pname}";
> +    rev = "v${version}";
> +    sha256 = "0s1d2jwijini7y1a3318yhb98mh1mw4pzlfx2zck3a8nqw984ki3";
> +  };
> +
> +  propagatedBuildInputs = [ pygments ];
> +
> +  doCheck = true;

```suggestion
```
that is the default.
