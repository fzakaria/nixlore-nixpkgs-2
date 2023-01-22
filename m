From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lookatme: reintroduce at 2.5.0
Date: Sun, 22 Jan 2023 19:38:09 +0000
Message-ID: <209302.rc1083531584@nixpkgs.nixlore.dev>
In-Reply-To: <209302.patch.ede36ed4df56@nixpkgs.nixlore.dev>
References: <209302@nixpkgs.nixlore.dev> <209302.patch.ede36ed4df56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209302#discussion_r1083531584
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lookatme/default.nix b/pkgs/development/python-modules/lookatme/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +          repo = "marshmallow";
> +          rev = "refs/tags/${version}";
> +          sha256 = "sha256-b1brLHM48t45bwUXk7QreLLmvTzU0sX7Uoc1ZAgGkrE=";
> +        };
> +      });
> +      # Requires mistune>=0.8,<1
> +      mistune = super.mistune.overridePythonAttrs (oldAttrs: rec {
> +        name = "${oldAttrs.pname}-${version}";

```suggestion
```
