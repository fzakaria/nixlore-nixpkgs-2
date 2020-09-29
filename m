From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm doesn't install themes in the right folder
Date: Tue, 29 Sep 2020 07:28:20 +0000
Message-ID: <98997.c700506273@nixpkgs.nixlore.dev>
In-Reply-To: <98997@nixpkgs.nixlore.dev>
References: <98997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98997#issuecomment-700506273
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


>   Where should I place this file?

next to configuration.nix and then import it inside configuration.nix (assuming you called it themes.nix):

imports = [ ./themes.nix ]; 

>   I'm pretty sure a lot
>   of newcomers are confused by some of nixos quirks that makes it in
>   particular instances more complicated than other distros

Yep.

>   I would add to the first main take-away that just a deletion of a
>   functionality might confuse people. Maybe adding a note to the package
>   itself would be a good idea

Ideally we patch sddm-kcm to show a notification of some kind.

>   Should I leave this issue opened for the main take-aways?

I have opened new tickets to track the actual issues so we can close this.
