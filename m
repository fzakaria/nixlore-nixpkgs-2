From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Wed, 13 Apr 2022 07:00:15 +0000
Message-ID: <151983.c1097629779@nixpkgs.nixlore.dev>
In-Reply-To: <151983@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#issuecomment-1097629779
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After 1h 41m... `hello` works

Why is building `hello` relevant? As far as I know it's not a fortran program. There are other fortran programs like `arpack` that might be more expensive for you to build while on staging but are better test cases.
