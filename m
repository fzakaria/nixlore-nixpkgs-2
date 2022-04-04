From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 495.44 -> 510.60.02
Date: Mon, 04 Apr 2022 14:36:15 +0000
Message-ID: <167188.c1087639167@nixpkgs.nixlore.dev>
In-Reply-To: <167188@nixpkgs.nixlore.dev>
References: <167188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167188#issuecomment-1087639167
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review sadly seems broken? Or I'm too stupid to use it:
```
tlater ~/Documents/Projects/nixpkgs $ nix run github:nixos/nixpkgs/nixos-21.11#nixpkgs-review -- rev HEAD
<snip>
Automatic merge failed; fix conflicts and then commit the result.
$ git worktree prune
Traceback (most recent call last):
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/cli/__init__.py", line 270, in main
    return cast(str, args.func(args))
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/cli/rev.py", line 12, in rev_command
    return review_local_revision(f"rev-{commit}", args, commit)
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 489, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged)
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 265, in review_commit
    self.start_review(self.build_commit(branch_rev, reviewed_commit, staged), path)
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 167, in build_commit
    self.git_merge(reviewed_commit)
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/review.py", line 135, in git_merge
    sh(["git", "merge", "--no-commit", "--no-ff", commit], cwd=self.worktree_dir())
  File "/nix/store/akifl73bvfm6vdxvlcgxbr4rw7k4x0sg-nixpkgs-review-2.6.3/lib/python3.9/site-packages/nixpkgs_review/utils.py", line 30, in sh
    return subprocess.run(command, cwd=cwd, check=check, text=True)
  File "/nix/store/ghkj7bcqraixj20qafwcpj0jwx56awda-python3-3.9.6/lib/python3.9/subprocess.py", line 528, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['git', 'merge', '--no-commit', '--no-ff', '6ffff269fc905568d9fdc51ed18b4c8683f04757']' returned non-zero exit status 1.
```
