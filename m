From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: fix build on aarch64-darwin
Date: Mon, 15 Aug 2022 12:13:11 +0000
Message-ID: <186701.c1214943870@nixpkgs.nixlore.dev>
In-Reply-To: <186701@nixpkgs.nixlore.dev>
References: <186701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186701#issuecomment-1214943870
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late log. My failure seems to be with the dep download.
```
> go: github.com/cpuguy83/go-md2man/v2@v2.0.1: Get "https://proxy.golang.org/github.com/cpuguy83/go-md2man/v2/@v/v2.0.1.mod": x509: OSStatus -26276
```
It's repeatable though. If https://github.com/NixOS/nixpkgs/pull/186701#issuecomment-1214440917 worked... maybe someone else on darwin intel can confirm?
