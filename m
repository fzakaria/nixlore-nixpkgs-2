From: "meebey" <meebey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smuxi: init at unstable-2023-07-01
Date: Tue, 22 Aug 2023 13:08:12 +0000
Message-ID: <249831.c1688155519@nixpkgs.nixlore.dev>
In-Reply-To: <249831@nixpkgs.nixlore.dev>
References: <249831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249831#issuecomment-1688155519
X-GitHub-Login: meebey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Replacing `gnome2.pango` with `pango` makes nix-review happy on my end, but not sure if this is the right way to go?
> > 
> > 
> > @stigtsp looks good to me, it builds and works, so I committed and pushed the change
> 
> Could you amend it into the `smuxi: init at unstable-2023-07-01` commit?

I could squash the commit but then the issue and solution won't be able to other people who may also run into it.
