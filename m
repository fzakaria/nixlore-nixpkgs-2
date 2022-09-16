From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Fri, 16 Sep 2022 09:16:02 +0000
Message-ID: <191079.rc972820201@nixpkgs.nixlore.dev>
In-Reply-To: <191079.patch.4ac641abc5aa@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.patch.4ac641abc5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r972820201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -154,6 +158,40 @@ let
> [...]
> +                  url = "https://de.wordpress.org/wordpress-6.0.1-de_DE.tar.gz";
> +                  sha256 = "sha256-dlas0rXTSV4JAl8f/UyMbig57yURRYRhTMtJwF9g8h0=";
> +                };
> +                # Installing simply means copying all files to the output directory
> +                installPhase = "mkdir -p $out; cp -r ./wp-content/languages/* $out/";
> +              };
> +            # And then pass this language to the languages list like this:
> +            in [ language-de ]

```suggestion
              })]
```
lets do this without let in to make the example less complex.
