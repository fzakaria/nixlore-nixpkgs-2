From: "milogert" <milogert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beekeeper-studio: init at 2.1.4
Date: Thu, 07 Oct 2021 14:09:15 +0000
Message-ID: <140700.c937830468@nixpkgs.nixlore.dev>
In-Reply-To: <140700@nixpkgs.nixlore.dev>
References: <140700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140700#issuecomment-937830468
X-GitHub-Login: milogert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kranzes I gave it a shot building things from source last night but I wasn't able to get it working. But I am not sure if their code is suited for that or not (I don't know enough about Nix vs Electron apps).

It seems like their `package.json` file just wants to build a whole electron app with an installer (like an AppImage) and I wasn't sure if I should try to modify a package.json file for us to use to build something that would be package-able with Nix's `electron` function.

I am still very new to creating packages like this, so any help is appreciated!
