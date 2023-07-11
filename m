From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Tue, 11 Jul 2023 21:45:13 +0000
Message-ID: <242721.c1631551907@nixpkgs.nixlore.dev>
In-Reply-To: <242721@nixpkgs.nixlore.dev>
References: <242721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242721#issuecomment-1631551907
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni Go tests may be skipped with e.g. `checkFlags = [ "-skip=TestFoo" ];`

-----

So I felt more ambitious today, have pushed a version that does not disable tests and instead patches the dependency in the go-modules drv (along with opening a PR upstream) and applied the local net exception. The builds are now succeeding.
