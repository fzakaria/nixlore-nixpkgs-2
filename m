From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: more `makeDesktopItem` cleanups
Date: Wed, 09 Mar 2022 17:55:58 +0000
Message-ID: <163468.c1063201375@nixpkgs.nixlore.dev>
In-Reply-To: <163468@nixpkgs.nixlore.dev>
References: <163468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163468#issuecomment-1063201375
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always thought an absolute path was preferred, did that change? I assume this just gets the binary from `PATH` which sounds a bit hackier, as I can't find any logic for it in `makeDesktopItem`. Not sure how we set up the environment for desktop files, just curious
