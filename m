From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: init
Date: Fri, 09 Apr 2021 18:19:03 +0000
Message-ID: <118629.c816870030@nixpkgs.nixlore.dev>
In-Reply-To: <118629@nixpkgs.nixlore.dev>
References: <118629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118629#issuecomment-816870030
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I would like to add to this list is, that options are explicitly declared. My original goal here was to make it possible, that the description and documentation would be enough to be used for more simple cases, and that configuration would be relativ strait forward, even if you had not writen a config before.

This is indeed valuable, but https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md only suggests to do so for a handful of options, not all of them because it makes modules really large and hard to maintain. I think having a good example for the rfc-42 style `settings` option can go a long way.

> I have to say at this point that a lot of work of mine went into this, so either way so im a also biased. 

Maybe the best is to wait for a third opinion then ;)
