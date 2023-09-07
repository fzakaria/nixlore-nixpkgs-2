From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 07 Sep 2023 16:22:53 +0000
Message-ID: <253876.rc1318855148@nixpkgs.nixlore.dev>
In-Reply-To: <253876.patch.7b5b3f512433@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.patch.7b5b3f512433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1318855148
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -740,6 +740,7 @@ in {
>    strongswan-swanctl = handleTest ./strongswan-swanctl.nix {};
>    stunnel = handleTest ./stunnel.nix {};
>    sudo = handleTest ./sudo.nix {};
> +  sudo-rs = handleTest ./sudo.nix { sudo = pkgs.sudo-rs; };

I'm having an horrible doubt, is this actually sufficient to override the `sudo` package *inside* the test VM?
