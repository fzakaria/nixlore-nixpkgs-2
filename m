From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pnpm_8.5.1_=E2=86=92_8.6.x?=
Date: Thu, 10 Aug 2023 18:39:45 +0000
Message-ID: <248366.c1673722692@nixpkgs.nixlore.dev>
In-Reply-To: <248366@nixpkgs.nixlore.dev>
References: <248366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248366#issuecomment-1673722692
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the following PR https://github.com/NixOS/nixpkgs/pull/248402 which updates all the nodePakages (and _latest as well)
was created by running `./pkgs/development/node-packages/generate.sh` from the top of the nixpkgs repo.
(before running this, make sure to pull latest master).
if you ever need an update for a package, you can run this and make the PR yourself.
The program takes about an hour to run though on a modern machine with a decent connection (this is why we don't run it so often).
