From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Tue, 13 Apr 2021 00:51:53 +0000
Message-ID: <119058.rc612049279@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.767cc9fa4dfd@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.767cc9fa4dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r612049279
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
> @@ -0,0 +1,49 @@
> [...]
> +              hangul = {
> +                layout = "dubeolsik";
> +              };
> +            };
> +          }
> +          '';
> +        description = ''
> +          Set kime config A full description is can be found at <link xlink:href="https://github.com/Riey/kime/blob/v${pkgs.kime.version}/docs/CONFIGURATION.md"/>.

```suggestion
          kime configuration. Refer to <link xlink:href="https://github.com/Riey/kime/blob/v${pkgs.kime.version}/docs/CONFIGURATION.md"/> for details on supported values.
```
