From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Thu, 30 Nov 2023 13:17:10 +0000
Message-ID: <243023.c1833769477@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1833769477
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs If I had a time machine, I would name `checkPhase` as `installCheckPhase`, and then we could name the target modification block as `postInstall` without confusion. (As @vcunat have mentioned, people expects `checkPhase` to come before `postInstall`.)

Would it be possible if we just rename `checkPhase` to installCheckPhase, and add an alias in the set pattern of `writeTextFile`?
