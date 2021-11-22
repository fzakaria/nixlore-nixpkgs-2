From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchFromGitHub` should not have `rev` argument compulsory if `useFetchGit` evaluates to true
Date: Mon, 22 Nov 2021 11:33:55 +0000
Message-ID: <146989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146989
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, `fetchFromGitHub` requires `rev` to be set to use the function. If `fetchGit` is used, though, `rev` could be omitted.

I am currently working in making `rev` optional but I am unsure my Nix skills are adequate for the job.

### Additional context
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix#L13

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146989
