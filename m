From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal-wlr: 0.3.0 -> 0.4.0 and module
Date: Fri, 18 Jun 2021 08:38:55 +0000
Message-ID: <127085.c863866863@nixpkgs.nixlore.dev>
In-Reply-To: <127085@nixpkgs.nixlore.dev>
References: <127085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127085#issuecomment-863866863
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson Yeah, that would be good.

PipeWire should not conflict with PulseAudio unless you also enable the Pulse server. For example, GNOME Shell also depends on PipeWire for screen sharing but still uses PulseAudio by default.
