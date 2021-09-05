From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git-lfs discussion
Date: Sun, 05 Sep 2021 08:22:23 +0000
Message-ID: <136766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136766
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Git-lfs allows repositories to avoid having huge files directly in the version control and will later be fetched from a remote location.

Since building and installing packages can not use internet connection the git-lfs files needs to be fetched at the same time as fetching the source.

I was trying to build a package where a npm package was using git-lfs and thus was unable to build.

My question is, how can we implement a way to fetch git-lfs and putting them in some sort of cache for the build or installation phase?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136766
