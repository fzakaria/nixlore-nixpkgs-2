From: "twlz0ne" <twlz0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-svn
Date: Fri, 15 Oct 2021 09:37:51 +0000
Message-ID: <130381.c944150301@nixpkgs.nixlore.dev>
In-Reply-To: <130381@nixpkgs.nixlore.dev>
References: <130381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130381#issuecomment-944150301
X-GitHub-Login: twlz0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak still get `git: 'svn' is not a git command.` after installing `gitSVN`:

```sh
$ nix-env -iA nixpkgs.gitSVN
...
pgen: command not found
t9901-git-web--browse.sh ........................... ok
t7610-mergetool.sh ................................. ok
t9903-bash-prompt.sh ............................... ok
t9902-completion.sh ................................ ok
All tests successful.
Files=930, Tests=22826, 2519 wallclock secs (12.34 usr  4.55 sys + 2512.70 cusr 3351.23 csys = 5880.82 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/private/tmp/nix-build-git-2.33.0.drv-0/git-2.33.0/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/private/tmp/nix-build-git-2.33.0.drv-0/git-2.33.0/t'
make[1]: Leaving directory '/private/tmp/nix-build-git-2.33.0.drv-0/git-2.33.0/t'
building '/nix/store/zc5q6rkcvr0892fa43ja4h2vn8rbnwk1-user-environment.drv'...
created 6096 symlinks in user environment

$ sw_vers
ProductName:    Mac OS X
ProductVersion: 10.13.6
BuildVersion:   17G14042

$ readlink -f (which git)
/nix/store/p202a7j8khib1y5bgg9r8akxwblkc7wf-git-2.33.0/bin/git

$ git svn --help
git: 'svn' is not a git command. See 'git --help'.

The most similar command is
        sst
```
