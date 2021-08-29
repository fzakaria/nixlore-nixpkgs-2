From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Sun, 29 Aug 2021 16:27:27 +0000
Message-ID: <135284.rc698039647@nixpkgs.nixlore.dev>
In-Reply-To: <135284.rc698034768@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.rc698034768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r698039647
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/weylus.nix b/nixos/modules/programs/weylus.nix
> @@ -0,0 +1,46 @@
> [...]
> +      type = listOf str;
> +      default = [ ];
> +      description = ''
> +        Weylus uses the uinput interface to simulate input events on Linux. To enable stylus and multi-touch support the user you're going to use must be added to this list. This allows them to synthesize input events system-wide, even when another user is logged in. Therefore, untrusted users should not be added to this list.
> +      '';
> +    };
> +
> +    package = mkOption {

Mostly flexibility. Maybe someone packages their own version but doesn't want to override the normal weylus package. 

I honestly just added it because I thought it was the norm, and I was expected to do that :shrug:.

I'd be open to removing it if you want
