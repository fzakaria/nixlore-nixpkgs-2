From: "wolfsprite" <wolfsprite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui error: No modules named 'dbus'
Date: Thu, 25 Aug 2022 23:35:07 +0000
Message-ID: <175512.c1227856998@nixpkgs.nixlore.dev>
In-Reply-To: <175512@nixpkgs.nixlore.dev>
References: <175512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175512#issuecomment-1227856998
X-GitHub-Login: wolfsprite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this? Just installed on 22.05 and ran into the exact same issue.

edit: even tried including dbus in installed packages prior to protonvpn and rebuilding, still the same error. :(

edit2: Solved by running:
```sh
sudo nix-channel --add https://nixos.org/channels/nixos-unstable
sudo nix-channel --update
sudo nixos-rebuild switch
```
but a little perturbed that I needed to switch from stable to unstable in order for a default package to function properly..
