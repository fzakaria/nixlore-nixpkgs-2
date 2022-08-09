From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: init at 3.0.7
Date: Tue, 09 Aug 2022 17:21:41 +0000
Message-ID: <185749.c1209657243@nixpkgs.nixlore.dev>
In-Reply-To: <185749@nixpkgs.nixlore.dev>
References: <185749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185749#issuecomment-1209657243
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, not a fan of the giant let-block. Could this be structured more like most derivations, rather than putting the whole thing in a let-block?

I modeled it after the [slack](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/slack/default.nix) client with the assumption that I would add darwin support in the future (just don't currently have an environment to test it, so I was not comfortable submitting it).

If that is not a good enough reason to keep it the way it is now, I am happy to modify it and add whatever paradigm is needed to support darwin in the future. 

> Also, welcome!

Thanks!
