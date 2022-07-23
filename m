From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Sat, 23 Jul 2022 21:41:06 +0000
Message-ID: <182409.c1193192359@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1193192359
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to fix the issues.

We need **both** .NET 7.0 *and* 6.0 to restore the dependencies for this project so that'll become a blocker soon (that's also the reason I didn't add `passthru.updateScript`).

Another issue was that it was generating a self-contained build by default which meant it was an actual binary instead of a .NET one.
