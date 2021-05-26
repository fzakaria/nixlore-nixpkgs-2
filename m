From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] chromium: 90.0.4430.212 -> 91.0.4472.77
Date: Wed, 26 May 2021 10:15:47 +0000
Message-ID: <124424.c848649153@nixpkgs.nixlore.dev>
In-Reply-To: <124424@nixpkgs.nixlore.dev>
References: <124424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124424#issuecomment-848649153
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer luckily that crash doesn't seem to be reproducible but thanks for posting it here. The test succeeded on my system:
```
$ nix-build -A nixosTests.chromium
/nix/store/ghc11w1b22f4p94gsilw05rhdxffmpkx-vm-test-run-chromium-stable
```

Not sure what happened in your case. I guess it's either a rare crash or maybe related to other issues like running out of memory or disk space.

Let's hope the Hydra build succeeds as well.
