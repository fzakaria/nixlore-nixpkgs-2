From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/security/pam.nix: add enableSSHAgentAuthNoHome
Date: Sat, 31 Oct 2020 07:17:26 +0000
Message-ID: <102187.rc515466748@nixpkgs.nixlore.dev>
In-Reply-To: <102187.rc515393618@nixpkgs.nixlore.dev>
References: <102187@nixpkgs.nixlore.dev> <102187.rc515393618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102187#discussion_r515466748
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -152,6 +152,20 @@ let
> [...]
>  
> +      sshAgentAuthNoHome = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = ''
> +          If set, the calling user's SSH agent is used to authenticate
> +          against the keys in the calling user's ssh keys, like
> +          sshAgentAuth. Use this option, when user trying to authenticate

added
