From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Fri, 08 Dec 2023 21:57:06 +0000
Message-ID: <243169.rc1421058315@nixpkgs.nixlore.dev>
In-Reply-To: <243169.rc1420854631@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev> <243169.rc1420854631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#discussion_r1421058315
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +        default = { };
> +        type = format.type;
> +        description = mdDoc ''
> +          Structured contents of the {file}`krb5.conf` file. See
> +          {manpage}`krb5.conf(5)` for details about configuration.
> +        '';
> +        example = {
> +          module = [ "" ];

This is from your patch ;)
TBH I wanted to remove it or change it to something else but forgot.
