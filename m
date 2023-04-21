From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update transitive-broken.yaml
Date: Fri, 21 Apr 2023 08:50:16 +0000
Message-ID: <226897.c1517495303@nixpkgs.nixlore.dev>
In-Reply-To: <226897@nixpkgs.nixlore.dev>
References: <226897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226897#issuecomment-1517495303
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, 20 Apr 2023, maralorn wrote:

> I have trouble reproducing what you are talking about. Are you on the master branch?
> I can’t find any mentions of storable-record 0.0.6.

Sorry, my mistake. I had some old lines from former versions of 
hackage-packages.nix lying around. With haskell-updates/HEAD I can now 
build storablevector. The version bound on bytestring is also relaxed at 
Hackage, now.


> You can be notified about compilation failures by entering yourself into the maintainer list here:
> 
> https://github.com/NixOS/nixpkgs/blob/98dc2474f769426e1c331d17b73a729458bfd862/pkgs/development/has
> kell-modules/configuration-hackage2nix/main.yaml#L139
> 
> You will then be pinged by us when we post a report like e.g. this:
> https://github.com/cdepillabout/nix-haskell-updates-status

perfect
