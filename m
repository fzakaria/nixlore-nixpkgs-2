From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-configurable: rename from vim_configurable
Date: Fri, 18 Mar 2022 20:03:32 +0000
Message-ID: <145351.c1072758490@nixpkgs.nixlore.dev>
In-Reply-To: <145351@nixpkgs.nixlore.dev>
References: <145351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145351#issuecomment-1072758490
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason to have two separate derivations for `vim` and `vim_configurable`? From what I've seen, `vim` could be defined from the configurable version by disabling most things. Then I think it would make more sense to rename `vim_configurable` to something like `vimFull` or `vim-full`, to align with the other packages (and make `vimHugeX` and `vim_configurable` aliases). Tell me if this makes sense.
