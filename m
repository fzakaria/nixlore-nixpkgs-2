From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint package doesn't build
Date: Fri, 08 Apr 2022 05:09:44 +0000
Message-ID: <167717.c1092446969@nixpkgs.nixlore.dev>
In-Reply-To: <167717@nixpkgs.nixlore.dev>
References: <167717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167717#issuecomment-1092446969
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you should just drop `golint`?

> NOTE: Golint is [deprecated and frozen](https://github.com/golang/go/issues/38968). There's no drop-in replacement for it, but tools such as [Staticcheck](https://staticcheck.io/) and go vet should be used instead.

Anyway, I started to bisect which commit introduced the issue.
