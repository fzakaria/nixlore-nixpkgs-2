From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `postHook` is undocumented
Date: Thu, 28 Oct 2021 20:58:37 +0000
Message-ID: <143473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143473
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`postHook` is undocumented.

### Steps To Reproduce

1. `git grep postHook`
2. See 27 lines, none of which in documentation.
3. `git blame` a bunch of revisions. Nothing useful.
4. Find a revision from 2004 5a00ba432ca2f90848930b242603a0cbb1e699a5. I guess 2004 wasn't the time to explain everything :)

### Expected ~behavior~ documentation

A clear and concise description of what you expect~ed~ to happen.

How does it relate to the other phases? What is it for? Should it be avoided for some reason?

It seems to run at the end of setup.sh, before `userHook`, which is also undocumented, although it does have a somewhat informative inline comment.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143473
