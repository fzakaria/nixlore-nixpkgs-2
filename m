From: "altwazar" <altwazar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: not sure how to set capabilities since it uses bubblewrap
Date: Mon, 24 Jul 2023 05:24:47 +0000
Message-ID: <208936.c1647229531@nixpkgs.nixlore.dev>
In-Reply-To: <208936@nixpkgs.nixlore.dev>
References: <208936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208936#issuecomment-1647229531
X-GitHub-Login: altwazar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this doesn't work with the nix store. I've tried a security wrapper, but it doesn't seem to work right with bubblewrap.

I get errors only with steam, steam-run, lutris, flatpak, but not with general applications like gimp. I think bubblewrap don't go well with another wrappers. This is unfortunate, because at the same time you can't run gamescope within steam on nixos .
Error:
```
bwrap: Unexpected capabilities but not setuid, old file caps config?
```
