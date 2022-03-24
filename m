From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wg-quick: add autostart option to interfaces
Date: Thu, 24 Mar 2022 11:38:01 +0000
Message-ID: <162219.c1077533535@nixpkgs.nixlore.dev>
In-Reply-To: <162219@nixpkgs.nixlore.dev>
References: <162219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162219#issuecomment-1077533535
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just thinking about implementing this, good stuff! On that note, would it make sense to add the same option to `networking.wireguard`? I wonder if it is viable, as its implementation seems more complex and made up of more systemd units:
https://github.com/NixOS/nixpkgs/blob/d2caa9377539e3b5ff1272ac3aa2d15f3081069f/nixos/modules/services/networking/wireguard.nix#L493-L497
