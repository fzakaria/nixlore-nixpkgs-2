From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: fix #243831
Date: Sat, 12 Aug 2023 09:33:38 +0000
Message-ID: <243838.c1675814132@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838#issuecomment-1675814132
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for not coming back to this sooner. The code and test looks good! I built it locally on my aarch64-darwin machine and also verified that the test with the old build and passes with the new build. I am sorry I don't have committer rights at the moment so I can't help you actually merge yet.

The last thing to do is to rebase this onto the staging branch, because the number of rebuilds are > 500. The instructions for that are [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging). I've messed it up before, so I always set the PR status to draft while I do it. This does mean that once it is merged, it could take a week or two before it reaches master (I'm sorry about that too).
