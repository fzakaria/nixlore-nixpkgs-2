From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Fri, 16 Dec 2022 01:09:25 +0000
Message-ID: <204023.c1354036383@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1354036383
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it is fair to have this as a migration path, and give time to the maintainer to move it to Python 3.
> 
> It's been almost three years.

I talked with @abathur in private. `oildev` used to be much more unstable before, so trying to create a Python 3 API wrapping `oildev` own's Python 2 implementation would be very fragile.

Nowadays this looks much more promising thanks to the stabilization of the code and the amount of tests that increased in the recent years.

Still this is a lot of work, so we should give time to the maintainer to do it's job.
