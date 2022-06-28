From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fastavro: 1.5.1 -> 1.5.2
Date: Tue, 28 Jun 2022 00:29:10 +0000
Message-ID: <179357.c1168075654@nixpkgs.nixlore.dev>
In-Reply-To: <179357@nixpkgs.nixlore.dev>
References: <179357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179357#issuecomment-1168075654
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treex/elegy failures appear to be pre-existing:
```
error: builder for '/nix/store/83lx9mqygnqy9lxvaawxnghjs8869shh-python3.9-treex-0.6.10.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./treex-0.6.10-py3-none-any.whl
       > Requirement already satisfied: flax<0.5.0,>=0.4.0 in /nix/store/b650g38bkp1n074bavpfx0pkr69n001r-python3.9-flax-0.4.1/lib/python3.9/site-packages (from treex==0.6.10) (0.4.1)
       > Requirement already satisfied: rich in /nix/store/x00i7cpmjr250n2vil87scb91h5vfwy6-python3.9-rich-12.4.4/lib/python3.9/site-packages (from treex==0.6.10) (12.4.4)
       > ERROR: Could not find a version that satisfies the requirement certifi<2022.0.0,>=2021.10.8 (from treex) (from versions: none)
       > ERROR: No matching distribution found for certifi<2022.0.0,>=2021.10.8
       >
       For full logs, run 'nix log /nix/store/83lx9mqygnqy9lxvaawxnghjs8869shh-python3.9-treex-0.6.10.drv'.
error: 1 dependencies of derivation '/nix/store/lvzrq7wxxgk7rfss46a88w7qid332yhv-python3.9-elegy-0.8.6.drv' failed to build
error: 2 dependencies of derivation '/nix/store/hg7nrybm14a4arml4mrjql25j4bmn9si-review-shell.drv' failed to build
```
