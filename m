From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: use lld from llvm 16 to link on darwin
Date: Fri, 14 Jul 2023 05:13:24 +0000
Message-ID: <243367.c1635283474@nixpkgs.nixlore.dev>
In-Reply-To: <243367@nixpkgs.nixlore.dev>
References: <243367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243367#issuecomment-1635283474
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aha, I see. Where does `isTargetDarwin` come from?

It’s substituted in the `fixupPhase` based on the value of `stdenv.targetPlatform.isDarwin`.

> Please let me know if you'd like me to apply these changes, or if you'd like to create a separate PR.

It’s up to you. This PR already has the context of the issue, so that might be easier, but I can also open a separate one.
