From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalendar: Icon theme "breeze" not found.
Date: Tue, 26 Apr 2022 15:45:23 +0000
Message-ID: <170352.c1109958157@nixpkgs.nixlore.dev>
In-Reply-To: <170352@nixpkgs.nixlore.dev>
References: <170352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170352#issuecomment-1109958157
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about trying to let kalendar build off of the same nixpkgs as your system? Just copy the file from https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/office/kalendar/default.nix#L97 and load it using callPackage from the same nixpkgs as your system (21.11) and try again.

Also, remove everything akonadi related in ~/.config, ~/.local and ~/.cache and restart (or relog) to ensure that there is no background process still running
