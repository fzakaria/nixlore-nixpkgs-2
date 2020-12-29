From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStaging: fix mingwSupport
Date: Tue, 29 Dec 2020 22:13:20 +0000
Message-ID: <107916.c752259977@nixpkgs.nixlore.dev>
In-Reply-To: <107916@nixpkgs.nixlore.dev>
References: <107916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107916#issuecomment-752259977
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107916` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- airwave

  18 packages built:

- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- playonlinux
- protontricks
- wine (wineFull)
- wineStaging (wine-staging)
- wineMinimal (winePackages.minimal)
- wineStable (winePackages.base)
- winePackages.staging
- wineUnstable (winePackages.unstable)
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full
- wineWowPackages.minimal
- wineWowPackages.staging
- wineWowPackages.unstable
- winetricks
```
builder for '/nix/store/cbr3ff9sdkm8iamm6h88bjfq0hf4hcsg-vstsdk368_08_11_2017_build_121.zip.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.
  Please go to http://www.steinberg.net/en/company/developers.html to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 vstsdk368_08_11_2017_build_121.zip
  or
    nix-prefetch-url --type sha256 file:///path/to/vstsdk368_08_11_2017_build_121.zip

  ***
cannot build derivation '/nix/store/10llwbwpa5f51pjw7a9amprznvd29nia-vstsdk368_08_11_2017_build_121.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6z088k5q93zgbbksh7dac6v3ik05df5a-airwave-1.3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c1vwrqm7wqnc7iq6q7j89v6aiah4ggj8-env.drv': 1 dependencies couldn't be built
error: --- Error ------------------------------------------------------------------- nix
```
