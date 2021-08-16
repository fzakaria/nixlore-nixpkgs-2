From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.readline: fix Setup.hs to work with Cabal 3
Date: Mon, 16 Aug 2021 08:12:34 +0000
Message-ID: <134124.c899313875@nixpkgs.nixlore.dev>
In-Reply-To: <134124@nixpkgs.nixlore.dev>
References: <134124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134124#issuecomment-899313875
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you send a PR to haskell-updates, then it should get merged into master.
>
> I think there is some sort of action that lets us automatically create a backport, so hopefully it is not too much additional work for you.

Ok, thanks. I'll look into sending this to `haskell-updates` then.

> One thing I was wondering, is there a repo for this readline package on github? If so, can you create an issue or send a PR there and link to it from a comment in the code? If you are able to send a PR, then you should also just be able to fetchpatch from that PR, which would mean that we wouldn't need to carry this patch around in nixpkgs.
>
> If there is no upstream repo, the we'll probably have to carry around this patch in nixpkgs.

I could not find any upstream repo for this package the other time, but from a bit of googling I believe [Jan Stolarek](https://github.com/jstolarek) may be the maintainer, I have just sent an email to them.

Otherwise I could also upload the source to my github and host the patch there, but that is also relatively ugly as it would end up being a sort of fork from hackage.

Should I close this PR then? I'll open another one to `haskell-updates`
