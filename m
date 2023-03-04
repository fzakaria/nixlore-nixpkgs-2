From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-systray: init at 2022-10-19
Date: Sat, 04 Mar 2023 17:23:35 +0000
Message-ID: <219502.c1454812071@nixpkgs.nixlore.dev>
In-Reply-To: <219502@nixpkgs.nixlore.dev>
References: <219502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219502#issuecomment-1454812071
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the reason:

```
Cannot nix-instantiate `tailscale-systray' because:
error: Package ‘libayatana-appindicator-0.5.92’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macstadium-x86-44911362/pkgs/development/libraries/libayatana-appindicator/default.nix:33 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
