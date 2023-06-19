From: "RusticCraftsman" <RusticCraftsman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub unusable on stable(2.3.2) and unstable(3.4.2) versions
Date: Mon, 19 Jun 2023 22:52:30 +0000
Message-ID: <234801.c1597850612@nixpkgs.nixlore.dev>
In-Reply-To: <234801@nixpkgs.nixlore.dev>
References: <234801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234801#issuecomment-1597850612
X-GitHub-Login: RusticCraftsman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check if [#223127 (comment)](https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1590020581) fixes your issue?

Hello,  i've got news, the problem persisted after moving to xorg.
Luckily, the problem was fixed following [#223127 (comment)](https://github.com/NixOS/nixpkgs/issues/223127#issuecomment-1590020581), the comment you passed to me, thank you so much, that was it, putting exactly that inside my configuration.nix , then `sudo nixos-rebuild switch` and then rebooting fixed the problem. Thanks again!
