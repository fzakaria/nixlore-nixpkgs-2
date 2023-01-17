From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[staging]_git:_2.39.0_=E2=86=92_2.39.1?=
Date: Tue, 17 Jan 2023 21:23:21 +0000
Message-ID: <211281.c1386068808@nixpkgs.nixlore.dev>
In-Reply-To: <211281@nixpkgs.nixlore.dev>
References: <211281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211281#issuecomment-1386068808
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. An adversary creates an attack commit with .gitattributes exploiting mentioned CVEs, and a message which passes the ofBorg message checks.
2. ofBorg checks out the PR with the exploit since trusted users is currently disabled.
3. (assumption) ofBorg runs on shared resources with Hydra (so no merge is needed to attack)
