From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 02 Oct 2022 08:37:53 +0000
Message-ID: <193757.rc985202180@nixpkgs.nixlore.dev>
In-Reply-To: <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev> <193757.patch.c1078e1720db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#discussion_r985202180
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -346,26 +343,65 @@ in
> [...]
> +        default = {
> +          UseDns = false;
> +          X11Forwarding = false;
> +        };
> +        description = lib.mdDoc "Verbatim contents of {file}`sshd_config`.";
> +        example = literalExpression ''{
> +          useDns yes
> +          X11Forwarding yes

```suggestion
          X11Forwarding = true;
```
