From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.networking.scripted.macvlan.x86_64-linux fails, blocking the channels
Date: Wed, 10 Feb 2021 19:10:58 +0000
Message-ID: <102482.c776943851@nixpkgs.nixlore.dev>
In-Reply-To: <102482@nixpkgs.nixlore.dev>
References: <102482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102482#issuecomment-776943851
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run the test locally, it fails (or rather gets stuck) once in five tries or so:

```
while true; do nix -vL build --rebuild -f. nixosTests.networking.scripted.macvlan; done
```

It will fail eventually, as @doronbehar said.
