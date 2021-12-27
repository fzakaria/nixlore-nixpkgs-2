From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Mon, 27 Dec 2021 18:06:46 +0000
Message-ID: <152029.c1001683322@nixpkgs.nixlore.dev>
In-Reply-To: <152029@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#issuecomment-1001683322
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My one suggestion is that I think it now makes sense to make the config location configurable à la #131356, could you add this option?
> 
> @lunik1 @rhoriguchi Do you have a specific use case in mind for making the configuration path configurable? Maybe this _can_ be integrated, but the `settings`-merging step makes symlinks and hardlinks impossible right now (due to [this line](https://github.com/NixOS/nixpkgs/pull/152029/files#diff-ccdc8494496fa82e2c07274c6267d2339b7f5223c89a36762cd1c59e2deec32aR94)). It would be possible to accommodate for a dynamic path, but if there is no need for this, I'd prefer to keep it simple.

Maybe I am missing something, but could the target of that `mv` not just be `$SOME_USER_SPECIFIED_CONFIG_LOCATION`?. The originial PR points to some use cases, but if this will overcomplicate the module I am happy to merge as-is.
