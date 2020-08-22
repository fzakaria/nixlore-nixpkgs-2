From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle: 2.0.0 -> 2.0.1
Date: Sat, 22 Aug 2020 15:11:53 +0000
Message-ID: <94317.r472932627@nixpkgs.nixlore.dev>
In-Reply-To: <94317@nixpkgs.nixlore.dev>
References: <94317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94317#pullrequestreview-472932627
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [X] package name fits guidelines
- [X] package version fits guidelines
- [X] package build on x86_64 / linux / non-NixOS
- [X] executables tested on x86_64 / linux / non-NixOS
- [X] all depending packages build

##### Possible improvements
These are pre-existing bugs:

Fix version:
```
$ souffle --version
Souffle: unknown(32bit Domains)
```

Fix missing `c++`:
```
$ souffle-config -h
/nix/store/67an881pbccqp3k38zsjkwy76c2cf3ks-souffle-2.0.1/bin/souffle-config: line 10: -std=c++17: command not found
Usage: /nix/store/67an881pbccqp3k38zsjkwy76c2cf3ks-souffle-2.0.1/bin/souffle-config [-hl]
  -h          Show usage
  -l          Libraries required for linking
```

##### Comments
Thanks :)

Reviewed-by: wchresta <wchresta@users.noreply.github.com>
