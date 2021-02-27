From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Sat, 27 Feb 2021 15:41:44 +0000
Message-ID: <100057.c787091822@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-787091822
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it on my pc with my personal plasma configuration.
It does not look like it has most problems besides the one I've mentioned.
As I've said the setup is now handled in `services.xserver.displayManager.setupCommands`, which only xinit and xpra do not respect.
