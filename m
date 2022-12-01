From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec: init at 1.4.2
Date: Thu, 01 Dec 2022 12:07:57 +0000
Message-ID: <203794.c1333670656@nixpkgs.nixlore.dev>
In-Reply-To: <203794@nixpkgs.nixlore.dev>
References: <203794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203794#issuecomment-1333670656
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this change attempts to only package the binaries, there is no effort made to create nixos modules. that can be completed as a later change.
> 
> can you clarify what if anything is not working, preferably in a way that I can reproduce it locally? alternatively, can you clarify what you mean by bouncers?

https://docs.crowdsec.net/docs/bouncers/intro

AFAIK the `crowdsec` binary is not useful without bouncers

`cscli` can interact with existing `crowdsec` deployments so I guess that can be immediately useful
