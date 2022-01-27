From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Revert 153594 doc optimization
Date: Thu, 27 Jan 2022 12:17:51 +0000
Message-ID: <156992.c1023148027@nixpkgs.nixlore.dev>
In-Reply-To: <156992@nixpkgs.nixlore.dev>
References: <156992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156992#issuecomment-1023148027
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A nixosTests.installer.simple` still fails.
I'm confused.

NB: don't translate that command to a nix-command invocation or whatever; could make a wrong difference. Should be plain old `nix-build` in a git clone.
