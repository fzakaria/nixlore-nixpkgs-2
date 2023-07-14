From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Fri, 14 Jul 2023 00:01:27 +0000
Message-ID: <243023.c1635071253@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1635071253
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems like both pre- and post-processing text built by this would be useful

It's natural to expect `preInstall` when `postInstall` exists.

However, the installation here is totally independent from the environment, and there's literally nothing before "installation" in current implementation. How could `preInstall` be useful here?
