From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Thu, 26 May 2022 05:21:56 +0000
Message-ID: <174099.c1138165212@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1138165212
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no process capabilities, insecure memory might get used

Looks like gnome-keyring requires capabilities so it cannot be actually installed via home-manager:

https://github.com/NixOS/nixpkgs/blob/41e3072c81afd17c7f932289048346a2ef1d2c61/nixos/modules/services/desktops/gnome/gnome-keyring.nix#L54-L59
