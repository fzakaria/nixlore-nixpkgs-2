From: "ERAGON007" <ERAGON007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't boot after Switching from KDE to xfce
Date: Wed, 28 Dec 2022 18:16:22 +0000
Message-ID: <208075.c1366835490@nixpkgs.nixlore.dev>
In-Reply-To: <208075@nixpkgs.nixlore.dev>
References: <208075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208075#issuecomment-1366835490
X-GitHub-Login: ERAGON007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've re-installed the NixOS by removing the old root partition and building a clean nixos and then got my old configuration and my packages.

but the problem couldn't be solved without forcing me to re-install the whole NixOS

it seems that the problem was with some writing operations. because before running the actual `nixos-rebuild switch`, i've run a `nixos-rebuild test` to see if it's working and cancelled it in middle of the process.

so i think someone has to prevent file corruption happenning to users related stuff when users cancels `nixos-rebuild` commands.
