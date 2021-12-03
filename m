From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Fri, 03 Dec 2021 01:45:29 +0000
Message-ID: <148358.c985145525@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-985145525
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't see an explicit failure, just looks like it timed out?
> 
> Git failed:
> 
> > ```
> > Test Summary Report
> > -------------------
> > t2200-add-update.sh                              (Wstat: 256 Tests: 17 Failed: 1)
> >   Failed test:  15
> >   Non-zero exit status: 1
> > Files=935, Tests=23360, 57 wallclock secs ( 9.75 usr  3.19 sys + 500.73 cusr 1106.84 csys = 1620.51 CPU)
> > Result: FAIL
> > make[1]: *** [Makefile:53: prove] Error 1
> > make[1]: Leaving directory '/build/git-2.34.1/t'
> > make: *** [Makefile:2885: test] Error 2
> > builder for '/nix/store/hnpagbqqjlnknprcn9nx8l9fwvd6h75r-git-2.34.1.drv' failed with exit code 2
> > ```

I searched for `error:` thinking it was a compile error, I think this is just a flakey test.
