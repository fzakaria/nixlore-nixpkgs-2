From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: 1.11.0 -> 1.11.1
Date: Sat, 30 Sep 2023 20:24:57 +0000
Message-ID: <258136.c1741852608@nixpkgs.nixlore.dev>
In-Reply-To: <258136@nixpkgs.nixlore.dev>
References: <258136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258136#issuecomment-1741852608
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy [On an earlier PR you pointed out](https://github.com/NixOS/nixpkgs/pull/250749#issuecomment-1688998312) that `TestCorefile1` has been broken on darwin since nixpkgs upgraded to 1.11.0, and reported the failure upstream ([coredns/coredns#6289](https://github.com/coredns/coredns/issues/6289)). Did you learn anything more about it?

As per upstream bug report `TestCorefile1` was failing on older macos, upgrading to latest fixed the issue
