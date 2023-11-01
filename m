From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gns3-server: init
Date: Wed, 01 Nov 2023 20:32:48 +0000
Message-ID: <252790.rc1379304034@nixpkgs.nixlore.dev>
In-Reply-To: <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
References: <252790@nixpkgs.nixlore.dev> <252790.patch.0db5959bd714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252790#discussion_r1379304034
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
> @@ -0,0 +1,278 @@
> [...]
> +          description = lib.mdDoc ''Username used to access the GNS3 server.'';
> +        };
> +
> +        passwordFile = lib.mkOption {
> +          type = lib.types.nullOr lib.types.path;
> +          default = null;
> +          description = lib.mdDoc ''
> +            A file containing the password of the SMTP server account.

```suggestion
            A file containing the password to access the GNS3 server..
```
