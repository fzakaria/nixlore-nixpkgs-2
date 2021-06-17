From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal-wlr: 0.3.0 -> 0.4.0 and module
Date: Thu, 17 Jun 2021 08:39:20 +0000
Message-ID: <127085.c863049572@nixpkgs.nixlore.dev>
In-Reply-To: <127085@nixpkgs.nixlore.dev>
References: <127085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127085#issuecomment-863049572
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writing the bit in the documentation makes me wonder if we should automatically enable Pipewire and xdg-desktop-portal-wlr when `programs.sway.enable` is `true`. It would definitely lead to a better user experience. The issue I see with that is that Pipewire kinda collides with Pulseaudio. I think it can be configured not to, but this would be confusing for wayland + pipewire without pulseaudio users.
