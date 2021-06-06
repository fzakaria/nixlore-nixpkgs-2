From: "ErnestKz" <ErnestKz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 10:50:39 +0000
Message-ID: <125893.c855378323@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893#issuecomment-855378323
X-GitHub-Login: ErnestKz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the warm welcome.

I've done `reactive-banana = doJailbreak super.reactive-banana;`

` nix-build --no-out-link -A haskellPackages.reactive-banana --arg config '{allowBroken = true;}'`

And it builds!

Is this enough for a merge? Is there something else that needs to be done?

I tried out 
`source ./maintainers/scripts/haskell/regenerate-hackage-packages.sh`

and got 
```
Starting hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix ...
Invalid option `--config'

Usage: hackage2nix [--version] [--hackage PATH] [--preferred-versions PATH] 
                   [--nixpkgs PATH] [--config PATH] [--platform PLATFORM]

Process shell exited abnormally with code 1
```

I'm wondering how it will be marked as non-broken.
