From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay/overriding improvement plan
Date: Wed, 30 Sep 2020 20:02:07 +0000
Message-ID: <99100.c701614083@nixpkgs.nixlore.dev>
In-Reply-To: <99100@nixpkgs.nixlore.dev>
References: <99100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99100#issuecomment-701614083
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those are just arbitrary arguments btw, they can even be `glitter: sparkles:`! The `super`/`self` is just a convention really

Yep, they can be arbitrary arguments. But in nixUnstable I notice that they're **not** anymore because of the check https://github.com/NixOS/nix/blob/b721877b85bbf9f78fd2221d8eb540373ee1e889/src/nix/flake.cc#L260
