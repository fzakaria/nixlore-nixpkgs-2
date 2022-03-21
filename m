From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: 0.14.0 -> 0.15.0
Date: Mon, 21 Mar 2022 13:30:51 +0000
Message-ID: <165076.c1073900702@nixpkgs.nixlore.dev>
In-Reply-To: <165076@nixpkgs.nixlore.dev>
References: <165076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165076#issuecomment-1073900702
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version for `go.mod` is for "The minimum version of Go required to compile packages in this module."

https://go.dev/doc/modules/gomod-ref#go

If this builds on `1.17` they're welcome to use `1.18` to build it in their CI but until they use breaking features such as generics the `go.mod` should really stay at `1.17`
