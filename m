From: "admercs" <admercs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code is broken after an update (again)
Date: Fri, 07 Jul 2023 15:07:00 +0000
Message-ID: <241337.c1625554058@nixpkgs.nixlore.dev>
In-Reply-To: <241337@nixpkgs.nixlore.dev>
References: <241337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241337#issuecomment-1625554058
X-GitHub-Login: admercs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Indeed, it appears to have been a Wayland issue! Setting the following `sessionVariable` in my `configuration.nix` has resolved it:

`environment.sessionVariables.NIXOS_OZONE_WL = "1";`

However, the window on Electron applications is in light mode while the rest of my computer is set to dark mode. How do I change the Electron app theme?
