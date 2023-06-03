From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: 20220517 -> 20230401, switch to PHP 8.1
Date: Sat, 03 Jun 2023 09:59:15 +0000
Message-ID: <232272.c1574823396@nixpkgs.nixlore.dev>
In-Reply-To: <232272@nixpkgs.nixlore.dev>
References: <232272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232272#issuecomment-1574823396
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, I might've been too quick - it looks like `arc diff` can sometimes fail 😅 

In my case I've got:

```
Launching editor "vim"...
Supply commit message for uncommitted changes, then save and exit.
Launching editor "vim"...
Provide the details for a new revision, then save and exit.
Linting...
 Exception 
Some linters failed:
    - RuntimeException: strlen(): Passing null to parameter #1 ($string) of type string is deprecated
(Run with `--trace` for a full exception trace.)
```

It looks like the newest-newest version of Arcanist fixes that (they've got a new commit four days ago) :smile:
