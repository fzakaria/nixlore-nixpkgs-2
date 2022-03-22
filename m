From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Tue, 22 Mar 2022 14:00:23 +0000
Message-ID: <164712.c1075217151@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1075217151
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Did prefetch.sh work fine? When I tried it with libtorch, it stopped for some reason. The problem is not well understood, but it is reproducible.
> 
> I'll double check it (I ran it in two steps before, so possible I made a mistake somewhere in updating the script)

prefetch.sh does seem to work ok for me: 

Note that it uses `nix hash` so I think it probably needs experimental `nix-command` or just `nixUnstable` to work.
