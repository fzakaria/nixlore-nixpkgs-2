From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit: 1.0.6 -> 1.1.1
Date: Thu, 22 Apr 2021 08:36:58 +0000
Message-ID: <120151.r641926822@nixpkgs.nixlore.dev>
In-Reply-To: <120151@nixpkgs.nixlore.dev>
References: <120151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120151#pullrequestreview-641926822
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120151#issuecomment-824652744)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-120151]$ ./results/bit/bin/bit
> bit 
       status                       Show the working tree status                                           
       pull --rebase origin master  Rebase on origin master branch                                         
       push --force-with-lease      force push with a safety net                                           
       stash pop                    Use most recently stashed changes                                      
       commit -am "                 Commit all tracked files                                               
       commit -a --amend --no-edit  Amend most recent commit with new changes                              
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
