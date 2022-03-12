From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: 1.8.20 -> 1.9.3
Date: Sat, 12 Mar 2022 13:18:13 +0000
Message-ID: <163718.c1065882199@nixpkgs.nixlore.dev>
In-Reply-To: <163718@nixpkgs.nixlore.dev>
References: <163718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163718#issuecomment-1065882199
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have checked it before, but now I see that there are already #117725 (1.8.20 -> 1.9.1) and  #150215 (1.8.20 -> 1.9.2). They may become obsolete by this PR.

I rebased onto the latest staging, added some changes from #117725, but re-enabled the parallel build: I could not reproduce the issue (I successfully rebuilt doxygen 10 times). I looked in the doxygen git history, but couldn't find where the issue may have been fixed since 1.9.1.

Other than [indicated previously](https://github.com/NixOS/nixpkgs/pull/117725#issuecomment-808974669), python3.8-pandas-1.3.5 builds fine for me:

```
= 132817 passed, 6325 skipped, 42045 deselected, 619 xfailed, 1 xpassed, 130 warnings in 738.54s (0:12:18) 
```
