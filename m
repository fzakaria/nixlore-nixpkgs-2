From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Sat, 19 Mar 2022 18:48:56 +0000
Message-ID: <164879.c1073061726@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1073061726
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My local build on my darwin machine is failing with the following sorts of errors:
```
 1/57 Test  #1: geodesic-test ....................Subprocess aborted***Exception:   0.11 sec
dyld[49253]: Library not loaded: @rpath/libproj.25.dylib
  Referenced from: /private/tmp/nix-build-proj-9.0.0.drv-0/source/build/bin/geodtest
  Reason: tried: '/nix/store/pll7kallqnbxhpjb6v0ql0kjndibwiyz-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libproj.25.dylib' (no such file), '/nix/store/pll7kallqnbxhpjb6v0ql0kjndibwiyz-swift-corefoundation-unstable-2018-09-14/Library/Frameworks/libproj.25.dylib' (no such file), '/usr/local/lib/libproj.25.dylib' (no such file), '/usr/lib/libproj.25.dylib' (no such file)
```

I see no reason why the 9.0 build should be causing this where 8.2 didn't so I'd like to see if this is just a local darwin issue to my machine (Monterey, stars aligning, etc) and whether ofborg is able to have it build similarly to 8.2.
