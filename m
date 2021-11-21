From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Sun, 21 Nov 2021 12:46:29 +0000
Message-ID: <138407.c974811331@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-974811331
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My argument is that we shouldn't change/remove the existing versioned Haskell packages on the 21.05 branch, because there could be users depending on them.
> 
> I'm not necessarily against this frozen package set PR for future release branches, like 21.11.

I just wanted to reiterate that my biggest contention with this was merging into 21.05.  I wouldn't have any big problem with merging this into 21.11 after branch-off.

(I do still feel like it is somewhat unfortunate that users won't be able to consider the versioned haskell packages stable on the release branches, but I don't think that is important enough to block this PR.)
