From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add pkgs.pulseaudio to pipewire-pulse user unit path
Date: Wed, 15 Jun 2022 10:15:49 +0000
Message-ID: <173160.c1156279628@nixpkgs.nixlore.dev>
In-Reply-To: <173160@nixpkgs.nixlore.dev>
References: <173160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173160#issuecomment-1156279628
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed an update to add a `lib.mkIf cfg.pulse.enable` guard to this change, since not everyone will have pipewire-pulse enabled and may not have the user unit
