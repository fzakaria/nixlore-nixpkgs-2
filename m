From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Sun, 03 Jul 2022 14:16:52 +0000
Message-ID: <124602.r1026860850@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#pullrequestreview-1026860850
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the following locally, to reproduce:
```
git clone https://github.com/NixOS/nixpkgs && cd nixpkgs
git fetch origin pull/124602/head:docs-user-onboarding
git checkout docs-user-onboarding
nix-build nixos/tests/installer.nix -A simple
```

Result:
```
...
(finished: waiting for the VM to power off, in 1.21 seconds)
(finished: run the VM test script, in 1888.63 seconds)
test script finished in 1888.63s
cleanup
(finished: cleanup, in 0.00 seconds)
/nix/store/nd6f5f05vs5gz9jbxbcgzkvagay50kca-vm-test-run-installer-simple
```

Reviewed-by: teutat3s <teutat3s@users.noreply.github.com>
