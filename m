From: "Kaligule" <Kaligule@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss package: setup missing out of the box
Date: Wed, 05 Jul 2023 19:49:05 +0000
Message-ID: <199299.c1622397335@nixpkgs.nixlore.dev>
In-Reply-To: <199299@nixpkgs.nixlore.dev>
References: <199299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199299#issuecomment-1622397335
X-GitHub-Login: Kaligule
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect that tt-rrs would work "out of the box" if the nixos-config is right. This doesn't seem to be the case, you had to call an php script after the nixos-rebuild. Interactivly, not declarativly. That sounds like it doesn't fit into nixos's way of doing things. I would expect that there is some canonical way to do this in [tt-rss.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/tt-rss.nix) (though I don't know enough about nixpkgs or php to be sure). Would you agree?
