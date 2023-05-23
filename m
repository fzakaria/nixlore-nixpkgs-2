From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: switch back to release tarball
Date: Tue, 23 May 2023 09:36:39 +0000
Message-ID: <233550.c1558913654@nixpkgs.nixlore.dev>
In-Reply-To: <233550@nixpkgs.nixlore.dev>
References: <233550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233550#issuecomment-1558913654
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Once it is cached by hydra, you should not need to download all the `source` derivations anymore. unless there are references on them? I don't understand why this is supposed to be "broken".
> > https://termbin.com/t1gh
> 
> See [#232621 (comment)](https://github.com/NixOS/nixpkgs/pull/232621#issuecomment-1557309679)

I see. then the references behave differently on darwin. But #233580 should fix both.
