From: "andreystepanov" <andreystepanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-cli don't connect
Date: Sun, 14 Aug 2022 11:39:10 +0000
Message-ID: <178563.c1214348404@nixpkgs.nixlore.dev>
In-Reply-To: <178563@nixpkgs.nixlore.dev>
References: <178563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178563#issuecomment-1214348404
X-GitHub-Login: andreystepanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding user to `networkmanager` group fixed the issue for me.

Here’s NixOS [documentation](https://search.nixos.org/options?channel=22.05&show=networking.networkmanager.enable&from=0&size=50&sort=relevance&type=packages&query=Networkmanager).

@ajmasia give it a try!
