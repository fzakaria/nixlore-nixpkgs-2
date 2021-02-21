From: "bmilanov" <bmilanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: add udev rules
Date: Sun, 21 Feb 2021 08:21:49 +0000
Message-ID: <113682.c782819136@nixpkgs.nixlore.dev>
In-Reply-To: <113682@nixpkgs.nixlore.dev>
References: <113682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113682#issuecomment-782819136
X-GitHub-Login: bmilanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good! The latest suggestion from Sandro to put the comment above the line is good as well.

I don't know why the build failed.. I can build fine on my machine.

Can anyone help with this message from the build? : 

`
anonymous function at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/games/enigma/default.nix:1:1 called without required argument 'xdg_utils', at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/lib/customisation.nix:69:16
`

FYI: I am keeping the review until the build from the bot passes. I need to check if this is the correct workflow or I can approve now, and sort bot build issues later.
