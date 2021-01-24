From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.localSystem gccarch issue
Date: Sun, 24 Jan 2021 02:11:20 +0000
Message-ID: <110651.c766276014@nixpkgs.nixlore.dev>
In-Reply-To: <110651@nixpkgs.nixlore.dev>
References: <110651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110651#issuecomment-766276014
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My issue started with:
```
9c213398b312e0f0bb9cdf05090fd20223a82ad0 is the first bad commit
commit 9c213398b312e0f0bb9cdf05090fd20223a82ad0
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Fri Jan 22 20:33:55 2021 -0500

    lib: Clean up how linux and gcc config is specified
    
    Second attempt of 8929989614589ee3acd070a6409b2b9700c92d65; see that
    commit for details.
    
    This reverts commit 0bc275e63423456d6deb650e146120c39c1e0723.
```
