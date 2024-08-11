From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Sun, 11 Aug 2024 02:50:35 +0000
Message-ID: <243023.c2282362812@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-2282362812
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pinging this PR, @ShamrockLee could you help us get a review from one of the required reviewers?

@ldub I'll file an issue trying to build consensus on this topic. (A Nix RFC seems overkill for such a minor design decision.)

Meanwhile, I would suggest that you exploit `checkPhase` when implementing `writeArgbashShellApplication` to work around the lack of `postBuild`.
