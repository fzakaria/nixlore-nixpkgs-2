From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chore: add typed pr templates
Date: Wed, 08 Jul 2020 03:18:38 +0000
Message-ID: <92676.c655257867@nixpkgs.nixlore.dev>
In-Reply-To: <92676@nixpkgs.nixlore.dev>
References: <92676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92676#issuecomment-655257867
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Example rendered `New Module` PR

##### Motivation for this change

##### General review

- [ ] module path fits the guidelines
- [ ] module tests succeed on ARCHITECTURE
- [ ] options have appropriate types
- [ ] options have default
- [ ] options have example
- [ ] options have descriptions
- [ ] No unneeded package is added to environment.systemPackages
- [ ] meta.maintainers is set
- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

##### Package build
```
Linux 5.4.0-7634-generic x86_64
---
No LSB modules are available.
Distributor ID:	Pop
Description:	Pop!_OS 20.04 LTS
Release:	20.04
Codename:	focal
```
- [x] package & dependend packages successfully built

`nixpkgs-review rev HEAD`
```console
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/78451/head:refs/nixpkgs-review/1
$ git worktree add /home/blaggacao/.cache/nixpkgs-review/pr-78451-11/nixpkgs 29cf4de2054b6d44fcba8a1b1a30257150c78ffa
Preparing worktree (detached HEAD 29cf4de2054)
Updating files: 100% (22067/22067), done.
HEAD is now at 29cf4de2054 Merge pull request #92596 from r-ryantm/auto-update/stress-ng
$ git merge --no-commit 5458f54a8301f59a8acf5d42856d84f8019efd8d
Already up to date.
warning: unknown setting 'experimental-features'
warning: unknown setting 'experimental-features'
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/blaggacao/.cache/nixpkgs-review/pr-78451-11/build.nix
warning: unknown setting 'experimental-features'
https://github.com/NixOS/nixpkgs/pull/78451
1 package built:
operator-sdk

warning: unknown setting 'experimental-features'
$ nix-shell /home/blaggacao/.cache/nixpkgs-review/pr-78451-11/shell.nix
warning: unknown setting 'experimental-features'
```
Result of `nixpkgs-review pr 78451` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- operator-sdk

- [x] `./results/operator-sdk/bin/operator-sdk --help`: ok

##### Documentation

- [ ] module documentation is declared in meta.doc
- [ ] introduced no ortographical errors

##### Possible improvements

##### Comments
