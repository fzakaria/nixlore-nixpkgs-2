From: "boyd8444" <boyd8444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia failed to build for linux-5.10.11
Date: Sat, 06 Feb 2021 19:39:13 +0000
Message-ID: <111727.c774530920@nixpkgs.nixlore.dev>
In-Reply-To: <111727@nixpkgs.nixlore.dev>
References: <111727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111727#issuecomment-774530920
X-GitHub-Login: boyd8444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the suggested change to `boot.kernelPackages = pkgs.unstable.linuxPackages_latest;` but received the following error:

```
building Nix...
building the system configuration...
error: attribute 'unstable' missing, at /etc/nixos/configuration.nix:11:25
(use '--show-trace' to show detailed location information)
```
What else do I need to do?
