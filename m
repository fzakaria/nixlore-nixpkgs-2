From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_git: fix variable shadowing
Date: Wed, 09 Jun 2021 16:51:35 +0000
Message-ID: <126385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126385
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The first substitution was not passed to the 2nd re.sub call as seems to
be the intention of the original change.


###### Things done

I haven't executed the script after this as I just spotted the typo while browsing the repo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126385
base-commit: 135ba31fa74c8f40bee9807e076c7b889c094c7c
