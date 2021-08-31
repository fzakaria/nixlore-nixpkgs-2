From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Tue, 31 Aug 2021 14:02:42 +0000
Message-ID: <135284.rc699356024@nixpkgs.nixlore.dev>
In-Reply-To: <135284.rc699263669@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.rc699263669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r699356024
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/weylus.nix b/nixos/modules/programs/weylus.nix
> @@ -0,0 +1,46 @@
> [...]
> +      '';
> +    };
> +
> +     users = mkOption {
> +      type = listOf str;
> +      default = [ ];
> +      description = ''
> +        Weylus uses the uinput interface to simulate input events on Linux. To enable stylus and multi-touch support the user you're going to use must be added to this list. This allows them to synthesize input events system-wide, even when another user is logged in. Therefore, untrusted users should not be added to this list.

Done, cleaned it up a bit as well. It was copied it straight from the package's readme
