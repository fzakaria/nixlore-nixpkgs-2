From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Fri, 22 Jan 2021 14:50:25 +0000
Message-ID: <110491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @alexarice @turion, I try to improve the usability of nix for Agda projects. This PR fixes I minor issue I encountered on the way. I few more PRs will follow.

###### Motivation for this change
The documentation nix command does not work.

###### Things done
Replaced the shell snippet
```
neosimsim@relaxo$ nix-env -iA agda
error: attribute 'agda' in selection path 'agda' not found
```
by
```
neosimsim@relaxo$ nix-env -f '<nixpkgs>' -iA agda
installing 'agdaWithPackages-2.6.1'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110491
base-commit: a773d882d152ad3001d2018e26f47a313b8afb32
