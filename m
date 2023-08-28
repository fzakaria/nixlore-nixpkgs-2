From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Mon, 28 Aug 2023 02:33:06 +0000
Message-ID: <231483.c1694913756@nixpkgs.nixlore.dev>
In-Reply-To: <231483@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#issuecomment-1694913756
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google has made some server-side changes that cause SSL issues. This has been fixed in the upcoming Flutter 3.13.0 PR, but that is a WIP and I'd prefer that this was merged first (it's easier to rebase on this than the other way round).

To fix the issue for review, the fixes for [Flutter](https://github.com/NixOS/nixpkgs/pull/251409/commits/a65834c1e6aee803d731b2e84bfab5d7e65fd9ea) and [Dart](https://github.com/hacker1024/nixpkgs/commit/b3594ce1ecb46f32027278f2e90d56f2ed359c57) can be cherry-picked.
