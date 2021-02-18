From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.packageurl: init at 0.9.4
Date: Thu, 18 Feb 2021 22:14:45 +0000
Message-ID: <113597.rc578782192@nixpkgs.nixlore.dev>
In-Reply-To: <113597.rc578649179@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev> <113597.rc578649179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597#discussion_r578782192
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -734,6 +734,12 @@
>      githubId = 1296771;
>      name = "Anders Riutta";
>    };
> +  armijnhemel = {

```
❯ git reset --soft HEAD~6
❯ git status
HEAD detached from FETCH_HEAD
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   maintainers/maintainer-list.nix
	new file:   pkgs/development/python-modules/packageurl-python/default.nix
	modified:   pkgs/top-level/python-packages.nix
❯ git restore --staged pkgs
❯ git status
HEAD detached from FETCH_HEAD
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   maintainers/maintainer-list.nix

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   pkgs/top-level/python-packages.nix

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	pkgs/development/python-modules/packageurl-python/
```
And then start committing things one by one again.
