From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Wed, 06 Dec 2023 15:30:12 +0000
Message-ID: <243169.rc1417515055@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1417192907@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1417192907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1417515055
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5.nix b/nixos/modules/security/krb5.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +            logging = {
> +              kdc = "SYSLOG:NOTICE";
> +              admin_server = "SYSLOG:NOTICE";
> +              default = "SYSLOG:NOTICE";
> +            };
> +          }
> +        '';

Ah cool, I thought example couldn't be an attrset for some reason.
