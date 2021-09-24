From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 24 Sep 2021 11:54:43 +0000
Message-ID: <102547.c926566495@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-926566495
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why [services.pipewire.media-session.package](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/desktops/pipewire/pipewire-media-session.nix#L46) doesn't default to `config.services.pipewire.package.mediaSession`? I changed `pipewire.package` and was surprised that the media session service didn't use the same package by default.
