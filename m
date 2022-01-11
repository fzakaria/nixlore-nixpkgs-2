From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf4: build fails on aarch64-darwin
Date: Tue, 11 Jan 2022 18:04:44 +0000
Message-ID: <128717.c1010224450@nixpkgs.nixlore.dev>
In-Reply-To: <128717@nixpkgs.nixlore.dev>
References: <128717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128717#issuecomment-1010224450
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'll take a look if get chance. It's probably somewhat fiddly because `doCheck` is already `false` here: the homebrew formula (linked above) passes a bunch of different build flags to cmake to disable tests for various things, it doesn't look like an easy fix relative to my personal nix skill level.

Btw, that link I mentioned:

> "Don't be too concerned about this. 90% of the problems we have
> with nc_test and nf_test are with the tests themselves. (Arrgh.)"

But that's [from '97](https://www.unidata.ucar.edu/support/help/MailArchives/netcdf/msg02113.html), lol.
