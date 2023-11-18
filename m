From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Sat, 18 Nov 2023 21:57:01 +0000
Message-ID: <228387.c1817659330@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#issuecomment-1817659330
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reply. Sorry if I made an impression that I want you to support it. I was only looking for review and someone to merge this PR. I put myself as maintainer, and happy to support this functionality.

About installing sudo parallel to doas, in my opinion it makes doas useless if it was installed for security purposes as the replacement for sudo. Maybe for multiuser systems it can serve a purpose via separating permissions to use each for each user, but in my particular case I only have one user (which is common for desktop use).

My main use case and motivation for adding this package to nixpkgs and nixos options were to support backward compatibility for scripts, copying and pasting commands, and some application which may require sudo.

This PR is a bit old, and I have been using doas-sudo-shim package for a while now. Unfortunately it only adds support for `-i` option. Which is not much more useful than a simple alias mapping sudo to doas. So I am considering trying to find a better solution, or to attempt to implement it myself.

I think I will close this PR for now. However, the package itself was merged a long time ago, and will be available for anyone else who is reading this.
