From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect requires manual iptables configuration to work
Date: Mon, 15 Mar 2021 15:27:05 +0000
Message-ID: <116388.c799510667@nixpkgs.nixlore.dev>
In-Reply-To: <116388@nixpkgs.nixlore.dev>
References: <116388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116388#issuecomment-799510667
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :)

First of all, it could be super awesome if there was a `programs.kdeconnect.enable` or `programs.phone-connect.enable` option that would free the correct ports **and** choose the right package - `kdeconnect` or `gsconnect` (at least by default) based on whether gnome or plasma DE is enabled. 

2ndly, when I had these issues with gsconnect, I did not have firewall enabled at all. Still I had issues only during the transition from kdeconnect to gsconnect and I can't put my finger on their source. I'm happy though that it helped you figure out what's needed to make it work.
