From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] octoprint: 1.5.3 -> 1.6.1
Date: Sun, 22 Aug 2021 15:50:10 +0000
Message-ID: <135302.rc693521150@nixpkgs.nixlore.dev>
In-Reply-To: <135302.patch.fe6d9366c9e5@nixpkgs.nixlore.dev>
References: <135302@nixpkgs.nixlore.dev> <135302.patch.fe6d9366c9e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135302#discussion_r693521150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -20,18 +21,51 @@ let
> [...]
> +                sha256 = "4efa1ae2d7c9865af48986de8aeb8504bf32c7f3d6fdc9353d34b21f4b127060";
> +              };
> +              doCheck = false;
> +            });
> +          }
> +        )
> +
> +        # Requires werkezug<2, cannot mkOverride because tests need to be disabled

```suggestion
        # Requires werkzeug<2, cannot mkOverride because tests need to be disabled
```
