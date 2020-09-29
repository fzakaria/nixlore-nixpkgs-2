From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay/overriding improvement plan
Date: Tue, 29 Sep 2020 22:44:56 +0000
Message-ID: <99100.c701031114@nixpkgs.nixlore.dev>
In-Reply-To: <99100@nixpkgs.nixlore.dev>
References: <99100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99100#issuecomment-701031114
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's just a big mess!

I totally agree, there's way to many things to get wrong and little corners. When I first started using nix there were overlays and I had a pretty confused time. 

I will also add that on nixUnstable there isn't `self: super:` anymore.
It's `final: prev:`, which I think makes it a bit more obvious with the proper documentation.
