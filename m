From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add pkgs.pulseaudio to pipewire-pulse user unit path
Date: Wed, 15 Jun 2022 10:20:49 +0000
Message-ID: <173160.c1156284664@nixpkgs.nixlore.dev>
In-Reply-To: <173160@nixpkgs.nixlore.dev>
References: <173160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173160#issuecomment-1156284664
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just pushed an update to add a `lib.mkIf cfg.pulse.enable` guard to this change, since not everyone will have pipewire-pulse enabled and may not have the user unit

There's more to enable conditionally if yo go that route 
https://github.com/NixOS/nixpkgs/blob/3fbc6854578adc1f0dca985bcec61c51a7e143fa/nixos/modules/services/desktops/pipewire/pipewire.nix#L237
