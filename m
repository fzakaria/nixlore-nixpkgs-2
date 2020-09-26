From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.epiphany frequently crashes in webprocess
Date: Sat, 26 Sep 2020 05:03:52 +0000
Message-ID: <98819.c699413245@nixpkgs.nixlore.dev>
In-Reply-To: <98819@nixpkgs.nixlore.dev>
References: <98819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98819#issuecomment-699413245
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, when I first used epiphany in NixOS it actually worked fine (I stick to intel and amd graphics). I believe it was in 3.36 that I noticed that it became unusable. Though, the issue you mentioned seems to show the same output, but it was just for NVIDIA users (with the time gap between https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-427537835). I think it might be reasonable to assume that crash outputs in that bug report and this one are just red herrings. And epiphany doesn't give any useful output without extra switches?


I will look at `WEBKIT_DISABLE_COMPOSITING_MODE=1`, though.
