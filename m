From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 06:50:58 +0000
Message-ID: <164016.rc830568086@nixpkgs.nixlore.dev>
In-Reply-To: <164016.rc829834273@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.rc829834273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830568086
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -0,0 +1,157 @@
> [...]
> +    };
> +
> +    systemd.additionalUpstreamUserUnits = mkOption {
> +      default = [];
> +      type = types.listOf types.str;
> +      example = [];
> +      description = ''
> +        Additional user units shipped with systemd that shall be enabled.

@flokli I think that's tangential to this PR, given this PR is just moving around existing code.
