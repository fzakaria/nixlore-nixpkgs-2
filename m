From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_seahub_9.0.10_=E2=86=92_11.0.0?=
Date: Sun, 15 Oct 2023 19:36:14 +0000
Message-ID: <258719.c1763484342@nixpkgs.nixlore.dev>
In-Reply-To: <258719@nixpkgs.nixlore.dev>
References: <258719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258719#issuecomment-1763484342
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a local branch that updates seafile-server and seahub to the latest, but it doesn't yet handle upgrading the local database. I'm also unsure I've covered every new python dependency, but it's at least got me to the point where it passes `nix-build -A nixosTests.seafile`, seahub working locally and I can upload a file.

In case that amount of work helps maintainers, please let me know and I can push my branch somewhere or open a draft PR against nixpkgs.

EDIT: if maintainers find themselves too busy at this moment, I could put in some more time and try to work the database migration out by myself and get a PR out for review.
