From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 12:12:24 +0000
Message-ID: <243169.rc1417184764@nixpkgs.nixlore.dev>
In-Reply-To: <243169.r1767350722@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.r1767350722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417184764
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +        '';
> +      };
> +
> +      settings = mkOption {
> +        default = {};
> +        description = mdDoc ''
> +          Structured contents of the `krb5.conf` file. See `krb5.conf(5)`
> +          for details about configuration.

```suggestion
          Structured contents of the {file}`krb5.conf` file. See {manpage}`krb5.conf(5)`
          for details about configuration.
```
