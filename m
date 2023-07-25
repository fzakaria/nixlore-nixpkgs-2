From: "kido5217" <kido5217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Tue, 25 Jul 2023 23:06:24 +0000
Message-ID: <244159.c1650683980@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1650683980
X-GitHub-Login: kido5217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still broken for me on default channel `nixos-23.05`

```sh
kido@vivec ~> sudo nix-channel --list
nixos https://nixos.org/channels/nixos-23.05
```
```sh
kido@vivec ~> sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for kido...
setting up tmpfiles
```
```sh
kido@vivec ~> sudo docker run hello-world
http: invalid Host header
```
Should I wait some more?
