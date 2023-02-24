From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build cycle detected when using niv on darwin-aarch64(M1) with unstable
Date: Fri, 24 Feb 2023 19:49:50 +0000
Message-ID: <217549.c1444355416@nixpkgs.nixlore.dev>
In-Reply-To: <217549@nixpkgs.nixlore.dev>
References: <217549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217549#issuecomment-1444355416
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm the issue; for a workaround, the x86_64-darwin package seems to work (assuming one has Rosetta active):
```shell
$ nix shell nixpkgs#legacyPackages.x86_64-darwin.niv
```
