From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/pam: assemble rules from modular configuration
Date: Tue, 10 Oct 2023 16:15:35 +0000
Message-ID: <255547.rc1352859965@nixpkgs.nixlore.dev>
In-Reply-To: <255547.rc1352826114@nixpkgs.nixlore.dev>
References: <255547@nixpkgs.nixlore.dev> <255547.rc1352826114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255547#discussion_r1352859965
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -18,6 +104,28 @@ let
> [...]
> +        # This option is experimental and subject to breaking changes without notice.
> +        visible = false;
> +
> +        description = lib.mdDoc ''
> +          PAM rules for this service.
> +
> +          ::: {.warning}
> +          This option and its suboptions are experimental and subject to breaking changes without notice.

What is the purpose if the options are not visible? The descriptions are not rendered in the manual. My thought was to make the warning prominent in the source code, since that's the only place these options can be seen.
