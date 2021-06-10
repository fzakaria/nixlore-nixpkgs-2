From: "Omoroca13" <Omoroca13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't launch discord from rofi
Date: Thu, 10 Jun 2021 08:12:52 +0000
Message-ID: <124965.c858412192@nixpkgs.nixlore.dev>
In-Reply-To: <124965@nixpkgs.nixlore.dev>
References: <124965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124965#issuecomment-858412192
X-GitHub-Login: Omoroca13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason for this is #110805
I have something similar with steam were the tray icon shows only the unknown icon instead of the steam icon.

![shot-1623312324](https://user-images.githubusercontent.com/54456290/121488764-aea0fa80-c9d3-11eb-8020-f53b3ca76c79.png)

if I try with
nix-shell -p rofi -I  nixpkgs=channel:nixos-20.09

![shot-1623312545](https://user-images.githubusercontent.com/54456290/121489005-eb6cf180-c9d3-11eb-90bb-7b265b8db58c.png)

it works

so its probably something with wrapping rofi with gdk-pixbuff

no clue how to fix this though
