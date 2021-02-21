From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: Conflict plymouth-quit, but more carefully
Date: Sun, 21 Feb 2021 16:02:45 +0000
Message-ID: <100569.c782880867@nixpkgs.nixlore.dev>
In-Reply-To: <100569@nixpkgs.nixlore.dev>
References: <100569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100569#issuecomment-782880867
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can still reproduce the issue before by adding the first hunk without the second hunk (i.e., reverting [ed20a54](https://github.com/NixOS/nixpkgs/commit/ed20a541c59f54e12824a867e1c288ef21963ea2)) and running `nixos-rebuild switch`. The second hunk avoids this problem.

It all sounds good to me :+1:
