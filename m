From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonvpn-GUI fails to connect
Date: Sun, 04 Feb 2024 20:47:17 +0000
Message-ID: <128114.c1925909600@nixpkgs.nixlore.dev>
In-Reply-To: <128114@nixpkgs.nixlore.dev>
References: <128114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128114#issuecomment-1925909600
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyabinary i see package is outdated as latest version is [4.1.10](https://github.com/ProtonVPN/proton-vpn-gtk-app/tags) when in repo it's:
- unstable -> `4.1.0-unstable-2023-10-25`
- 23.11 -> `1.12.0` does not work at all as API probably changed

I wanted to update it but it's complicated a little, say not my level of understanding nix :) 

edit: shouldn't package be renamed to `protonvpn-gtk` or something like that as it's totally different project and repository?
