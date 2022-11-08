From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Tue, 08 Nov 2022 22:22:24 +0000
Message-ID: <184833.r1172886807@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#pullrequestreview-1172886807
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This appears to only add support for qemu's graphics, and so wouldn't work on almost any hardware without further changes to include graphics drivers (and firmware) in stage 1.

Also, I agree with @samueldr. I think it is a big ask to require functional hardware accelerated graphics in stage 1. We have enough trouble with that in stage 2 as it is. I think it would be extremely difficult to make this reliably usable on a wide variety of hardware.
