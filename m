From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Sun, 01 Nov 2020 16:01:02 +0000
Message-ID: <102347.c720110669@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-720110669
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried it (thanks a lot for this work), and I got rid the first errors I use to have (so guess it's quite an improvement already and it would make sense to merge since 20.09 is completely broken right now), but I still have an error with a package `mlt` that is marked as broken:

```
Package ‘mlt-6.22.1’ in /nix/store/3xbc4j5k2qlhlw2wy5jbw2qfrhc6daca-source/pkgs/development/libraries/mlt/qt-5.nix:67 is marked as broken, refusing to evaluate.
```

I didn't explicitely installed that package, so not sure where it comes from. Maybe it's not related at all with this PR, but the fact that the issues comes from `qt-5.nix` makes me think that this PR could be related.

Thanks a lot!
