From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```nixos-rebuild test``` with ```users.mutableUsers = false;``` erases user and root credentials permanently
Date: Sun, 20 Feb 2022 15:05:08 +0000
Message-ID: <161072.c1046257420@nixpkgs.nixlore.dev>
In-Reply-To: <161072@nixpkgs.nixlore.dev>
References: <161072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161072#issuecomment-1046257420
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The documentation](https://search.nixos.org/options?channel=unstable&show=users.mutableUsers&from=0&size=50&sort=relevance&type=packages&query=mutableUsers) says that this is the expected behaviour. `nixos-rebuild test` activates the built system without adding a boot entry. It doesn't mean the activation can't have any effects.
