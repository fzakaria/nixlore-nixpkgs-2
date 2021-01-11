From: "domust" <domust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Mon, 11 Jan 2021 21:02:31 +0000
Message-ID: <101864.c758221039@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-758221039
X-GitHub-Login: domust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have made significant progress today. I needed to define service module, which handles systemd services.
My code so far: https://github.com/domust/nixpkgs/commit/1ccd3e1928e89bb313dfbf75eea49c7b1c7c26c0

This article helped tremendously: https://nixos.wiki/wiki/NixOS:extend_NixOS
Also, a lot of reading of nixpkgs, for example, how docker accomplishes `virtualization.docker.enable = true;` type of installation.
Currently I'm testing my changes, because I'm still not sure if it works.
