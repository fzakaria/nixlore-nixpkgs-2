From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: xvfb_run -> xvfb-run
Date: Sat, 08 May 2021 13:51:53 +0000
Message-ID: <122003.c835372413@nixpkgs.nixlore.dev>
In-Reply-To: <122003@nixpkgs.nixlore.dev>
References: <122003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122003#issuecomment-835372413
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you use ripgrep to double check that you didn't miss something that is not always evaluated?

Yes.

 - Semi-automated find and replace with vscode
 - `git add --patch`
 - `git show -U0 --word-diff --word-diff-regex=.` to check
 - ofborg

I'll merge this after ofborg, to avoid another merge conflict.
