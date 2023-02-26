From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Sun, 26 Feb 2023 21:37:33 +0000
Message-ID: <202935.c1445473905@nixpkgs.nixlore.dev>
In-Reply-To: <202935@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#issuecomment-1445473905
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated some of the python modules and added some tests, along with general cleanup in this latest change.

I was wondering, is there a good way to combine the individual derivations for each component into one large `activitywatch` derivation for people to install? I think it'd be more userfriendly than having to add `aw-server-rust`, `aw-qt`, `aw-watcher-window`, and `aw-watcher-afk` to your packages.

Alternatively, maybe a NixOS module would be a good way to do it to, to allow for autostart?
