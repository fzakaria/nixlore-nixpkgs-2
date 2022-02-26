From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Sat, 26 Feb 2022 11:41:52 +0000
Message-ID: <161521.c1052058301@nixpkgs.nixlore.dev>
In-Reply-To: <161521@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#issuecomment-1052058301
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bikeshed: pgadmin4 or pgadmin as module name?

I'd suggest `pgadmin`. 

pgadmin3 doesn't need a module, and we already aliased pgadmin --> pgadmin4

EDIT:
Nevermind, we didn't alias. I'd still use `pgadmin`. Maybe we should alias :shrug:
