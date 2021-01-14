From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update upstream git repository for safe-rm
Date: Thu, 14 Jan 2021 12:33:09 +0000
Message-ID: <101386.c760167968@nixpkgs.nixlore.dev>
In-Reply-To: <101386@nixpkgs.nixlore.dev>
References: <101386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101386#issuecomment-760167968
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> @SuperSandro2000 please avoid changing the base branch to avoid
>> spamming tens of maintainers. Thank you :)
>
> Sometimes it works but 3 out of 4 times it does not. I wish GitHub had
> a feature where I can just pick that one commit into another branch.

I think if you reset to the merge base of the old and new branches, pick
your commit onto that, force push, and then change the base branch, it
won't spam anybody.
