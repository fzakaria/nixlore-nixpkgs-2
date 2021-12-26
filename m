From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Sun, 26 Dec 2021 14:01:00 +0000
Message-ID: <136762.c1001187662@nixpkgs.nixlore.dev>
In-Reply-To: <136762@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#issuecomment-1001187662
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah. interesting...
```
[alice@applePrincess:~/work/nixpkgs]$ git checkout f6e7906f2fe7991cd88661b87176f71b4b30e897
Updating files: 100% (2444/2444), done.
Note: switching to 'f6e7906f2fe7991cd88661b87176f71b4b30e897'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at f6e7906f2fe Chowtapemodel: unstable-2020-12-12 -> 2.10.0

[alice@applePrincess:~/work/nixpkgs]$ nix build .#CHOWTapeModel

[alice@applePrincess:~/work/nixpkgs]$ ./
doc/         .git/        .github/     lib/         maintainers/ nixos/       outputs/     pkgs/        result/      

[alice@applePrincess:~/work/nixpkgs]$ readlink ./result
/nix/store/nwh68dwa7scn22si02s8c6yqs4if5lhd-CHOWTapeModel-2.10.0

[alice@applePrincess:~/work/nixpkgs]$ ./result/bin/CHOWTapeModel 

```
It builds manually.
