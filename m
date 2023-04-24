From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fprintd settings
Date: Mon, 24 Apr 2023 19:29:50 +0000
Message-ID: <217726.rc1175700738@nixpkgs.nixlore.dev>
In-Reply-To: <217726.patch.fcb86f699359@nixpkgs.nixlore.dev>
References: <217726@nixpkgs.nixlore.dev> <217726.patch.fcb86f699359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217726#discussion_r1175700738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -881,6 +881,26 @@ in
> [...]
> +        '';
> +      };
> +      timeout = mkOption {
> +        type = types.int;
> +        default = 30;
> +        description = lib.mdDoc ''
> +          The amount of time (in seconds) before returning an authentication
> +          failure, with 10 seconds being the minimum.

same here
