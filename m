From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 16 Feb 2021 21:41:32 +0000
Message-ID: <112095.c780135508@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-780135508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git fails its tests on aarch64
https://nix-cache.s3.amazonaws.com/log/x3hkzfhpc0yr7na3sh92skyxa3n9bl43-git-2.30.0.drv

Update: Can't reproduce. :disappointed: Job restarted.

```
t9834-git-p4-file-dir-bug.sh ....................... skipped: skipping git p4 tests; no p4 or p4d
===(   21989;1320  1/?  0/? )===========================================/build/git-2.30.0/t/../contrib/completion/git-completion.bash: line 396: compgen: command not found
t9901-git-web--browse.sh ........................... ok                 
t9903-bash-prompt.sh ............................... ok                 
t9902-completion.sh ................................ ok     
All tests successful.
Files=913, Tests=22264, 1332 wallclock secs (17.14 usr  3.93 sys + 1191.78 cusr 1532.54 csys = 2745.39 CPU)
Result: PASS
make clean-except-prove-cache
make[2]: Entering directory '/build/git-2.30.0/t'
rm -f -r 'chainlinttmp'
rm -f -r 'trash directory'.* 'test-results'
rm -f -r valgrind/bin
make[2]: Leaving directory '/build/git-2.30.0/t'
make[1]: Leaving directory '/build/git-2.30.0/t'
/nix/store/wy4fmv8ykahkw5nmfjwkn3i2h6lpim87-git-2.30.0
```
