From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH won't work after sleep by inactivity in GNOME sessions
Date: Tue, 23 Jun 2020 12:52:02 +0000
Message-ID: <91351.c648124941@nixpkgs.nixlore.dev>
In-Reply-To: <91351@nixpkgs.nixlore.dev>
References: <91351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91351#issuecomment-648124941
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please disable https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/gdm.nix#L114, this will be documented in https://github.com/NixOS/nixpkgs/pull/86288
