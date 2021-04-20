From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 20 Apr 2021 19:19:17 +0000
Message-ID: <119719.c823538003@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-823538003
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also like to point out that, as you mention, upstream highly suggests **not** packaging this application and just running their docker image or whatever. Are you going to be able to properly maintain this in nixpkgs?

This is a very valid concern regarding quality and long-term support of packages in NixOS.
Regarding the suggestion from upstream, I guess it's because they prefer to focus their effort on their bundle.
Both docker image and bundled binaries are non starters for me: I'd rather not run an untrusted binary, especially when it is handling your data.

As for my ability to maintain the package: any answer would be an empty promise :smile: 
My main motivation to properly package seafile on NixOS is to migrate and existing deployment (on Debian) to a new NixOS machine.
It has been running for years and I'd like it to be that way on NixOS too, I guess that's a good enough incentive to keep the package updated.

Now, to be honest, I'm not a nix expert (learnt a lot thanks to your great feedback here already) and I hope this service can get enough community interest to get some help on the long-term.
