From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: remove phases
Date: Fri, 23 Jul 2021 20:25:07 +0000
Message-ID: <131106.c885895650@nixpkgs.nixlore.dev>
In-Reply-To: <131106@nixpkgs.nixlore.dev>
References: <131106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131106#issuecomment-885895650
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i agree to rename the commit.

but having `dontConfigure` and `dontBuild` set to true i would guess it is not wanted: https://github.com/NixOS/nixpkgs/pull/130194#issuecomment-881969030
> buildPhase is probably a no op. We should only disable it if it is causing problems.
