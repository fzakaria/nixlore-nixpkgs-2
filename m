From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 09:49:40 +0000
Message-ID: <153426.rc777949618@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r777949618
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -123,6 +123,21 @@ in {
> [...]
> +        default = false;
> +        description = ''
> +          If true, a system-wide PipeWire service and socket is enabled
> +          allowing all users in te "audio" group to use it simultaneously.
> +          If false, then user units are used instead, restricting access
> +          to only one user.
> +
> +          This is however not recommended and disabled by default according to

this read as if the default value of `false` is not recommended
