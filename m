From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 13 Jul 2023 21:26:01 +0000
Message-ID: <243169.rc1263068175@nixpkgs.nixlore.dev>
In-Reply-To: <243169.patch.a4a9be35f4a8@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.patch.a4a9be35f4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1263068175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/krb5/example-config.nix b/nixos/tests/krb5/example-config.nix
> @@ -12,70 +12,70 @@ import ../make-test-python.nix ({ pkgs, ...} : {
> [...]
> +              initial_timeout = 1;
> +            };
> +          };
> +          plugins = {
> +            ccselect = {
> +              disable = "k5identity";
> +            };
> +          };

```suggestion
          plugins.ccselect.disable = "k5identity";
```
