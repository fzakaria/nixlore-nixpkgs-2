From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tahoe: support all storage config with a freeform module
Date: Tue, 12 Apr 2022 16:51:22 +0000
Message-ID: <166601.rc848657072@nixpkgs.nixlore.dev>
In-Reply-To: <166601.rc846411964@nixpkgs.nixlore.dev>
References: <166601@nixpkgs.nixlore.dev> <166601.rc846411964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166601#discussion_r848657072
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/tahoe/default.nix b/nixos/modules/services/network-filesystems/tahoe/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +      '';
> +    };
> +    client.introducer = mkOption {
> +      type = types.nullOr types.str;
> +      description = ''
> +        The furl for a Tahoe introducer node.
> +
> +        Like all furls, keep this safe and don't share it.

Yes this can be handled in a follow-up. I just wanted to make sure you noticed, as you seem to care about tahoe.
