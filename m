From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: fails to build
Date: Tue, 29 Dec 2020 06:41:59 +0000
Message-ID: <107376.c751967608@nixpkgs.nixlore.dev>
In-Reply-To: <107376@nixpkgs.nixlore.dev>
References: <107376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107376#issuecomment-751967608
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The channel has since advanced and latest nixos-unstable works:
```
 ~$  sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
 ~$ nix-shell -p pkgs.home-assistant --run "hass --version"                                                                                                                                                                     
[…]
2020.12.1
```
Closing.
