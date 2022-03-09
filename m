From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Wed, 09 Mar 2022 14:26:18 +0000
Message-ID: <163075.c1062975299@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#issuecomment-1062975299
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyaeanyx I've just pushed a new commit to update a comment in nixos-generate-config that could be misleading otherwise. Anyway, if people try to enable pulseaudio anyway they should hit the assertion `services.pipewire.pulse.enable => !hardware.pulseaudio.enable`.

With this I think it's enough to avoid most issues, does that make sense to you?
