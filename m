From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Sun, 02 May 2021 13:37:43 +0000
Message-ID: <121490.c830811125@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-830811125
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message for the main commit here is crucial documentation that can't be changed afterwards; it is therefore critical to get this right. I'd propose something like:

> treewide: format with nixpkgs-fmt
> 
> If you are seeing this in git blame, you have not set up .git-blame-ignore-revs properly. To do this, you need to run the following command once:
> 
>     git config blame.ignoreRevsFile .git-blame-ignore-revs
> 
> This should work with all local tools.
> For more information see [INFO URL].

The info URL is so we can give more information in the future.
