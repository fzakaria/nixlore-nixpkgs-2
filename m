From: "scotabroad" <scotabroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kile-wl:_2021-09-30_=E2=86=92_2023-07-23?=
Date: Sun, 27 Aug 2023 04:51:04 +0000
Message-ID: <251079.c1694569413@nixpkgs.nixlore.dev>
In-Reply-To: <251079@nixpkgs.nixlore.dev>
References: <251079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251079#issuecomment-1694569413
X-GitHub-Login: scotabroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Superseded by #250957?

No. That pull request failed to fix [#248408](https://github.com/NixOS/nixpkgs/issues/248408) as it only changed the cargo hash, but not the gitlab hash, meaning it was still pulling the 2021 code. This pull request will update the gitlab hash to the latest version.
