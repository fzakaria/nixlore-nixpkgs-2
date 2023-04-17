From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 17 Apr 2023 16:46:33 +0000
Message-ID: <179136.c1511729833@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1511729833
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up, I can't figure out how to get this `fetchDeps` script… @deliciouslytyped, did you manage to use the script?

Edit:
I found it this way:
```bash
$ nix repl '<nixpkgs>'
> :b (callPackage ./default.nix {}).passthru.fetch-deps
```
`./default.nix` being the package I'm working on.

Edit2: correct a typo spot below
