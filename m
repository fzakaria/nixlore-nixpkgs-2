From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubioath-flutter: 6.1.0 -> 6.2.0
Date: Tue, 09 May 2023 10:20:13 +0000
Message-ID: <230674.c1539876890@nixpkgs.nixlore.dev>
In-Reply-To: <230674@nixpkgs.nixlore.dev>
References: <230674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230674#issuecomment-1539876890
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, no changes in build errors but eval now takes 10x longer

```
rror: builder for '/nix/store/bj1fnmxkbw03fbcwdhqj0wlyp922023c-yubioath-flutter-helper-6.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/helper
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/helper/dist /build/source/helper
       > Processing ./authenticator_helper-0.1.0-py3-none-any.whl
       > Requirement already satisfied: zxing-cpp in /nix/store/lj52z8f3cmlll6bl6sgrmwvi7kcn0a3a-python3.10-zxing_cpp-1.4.0/lib/python3.10/site-packages (from authenticator-helper==0.1.0) (1.4.0)
       > ERROR: Could not find a version that satisfies the requirement yubikey-manager==5.1.0 (from authenticator-helper) (from versions: none)
       > ERROR: No matching distribution found for yubikey-manager==5.1.0
       >
       For full logs, run 'nix log /nix/store/bj1fnmxkbw03fbcwdhqj0wlyp922023c-yubioath-flutter-helper-6.2.0.drv'.
```
