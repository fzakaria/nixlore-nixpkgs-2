From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] saw-tools: update license
Date: Wed, 27 Jan 2021 10:13:25 +0000
Message-ID: <110920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110920
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When trying to use saw package, I get:

> Package ‘saw-tools-0.1.1-20150731’ in /nix/store/brydnggk5q9dr7d226fnda0yalipk7q7-source/pkgs/applications/science/logic/saw-tools/default.nix:54 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

However, the project is actually licensed with BSD 3 ([https://github.com/GaloisInc/saw-script/blob/master/LICENSE](https://github.com/GaloisInc/saw-script/blob/master/LICENSE))

###### Things done
Change license of nix expression to reflect actual license of project.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110920
base-commit: b1c006f05599b41b798e47baa4d9ba6d1a8c07a5
