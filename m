From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-benedict: fix broken build
Date: Mon, 08 Aug 2022 22:05:48 +0000
Message-ID: <185729.c1208662015@nixpkgs.nixlore.dev>
In-Reply-To: <185729@nixpkgs.nixlore.dev>
References: <185729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185729#issuecomment-1208662015
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 185729` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- dvc
- dvc-with-remotes

  2 packages built:

- python310Packages.python-benedict
- python39Packages.python-benedict

dvc depends on python-benedict but is marked as broken: https://github.com/NixOS/nixpkgs/pull/185703
