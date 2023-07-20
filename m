From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nextcloud_27.0.0_=E2=86=92_27.0.1?=
Date: Thu, 20 Jul 2023 20:30:29 +0000
Message-ID: <244506.c1644561416@nixpkgs.nixlore.dev>
In-Reply-To: <244506@nixpkgs.nixlore.dev>
References: <244506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244506#issuecomment-1644561416
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to work on a GitHub Actions that automatically, bumps the version if it is just a minor version bump, is that something possible ?

While I *think* we have GH Actions for a _very small_ subset of packages, I'm not a big fan of multiple infrastructures for upgrading packages considering that we also have @r-ryantm 

Also, when merging a Nextcloud update it's always a good idea for $maintainer to actually deploy this to a live instance for testing, so manual intervention is needed anyways and I don't consider the version bump that much of an additional burden %)
