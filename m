From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beekeeper-studio: 3.3.8 -> 3.4.3, cross platform
Date: Mon, 05 Sep 2022 05:08:45 +0000
Message-ID: <177655.c1236545052@nixpkgs.nixlore.dev>
In-Reply-To: <177655@nixpkgs.nixlore.dev>
References: <177655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177655#issuecomment-1236545052
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work, thank you! Is it possible to get rid of the duplicate binary in `/bin`?
```
[nix-shell:~/.cache/nixpkgs-review/pr-177655]$ ls ./results/beekeeper-studio/bin/ -la
total 8
dr-xr-xr-x 1 root root 76 Jan  1  1970 .
dr-xr-xr-x 1 root root 16 Jan  1  1970 ..
lrwxrwxrwx 2 root root 93 Jan  1  1970 beekeeper-studio -> /nix/store/s0j6288hy6dp1zfprzdrjw9nbwhahhyq-beekeeper-studio-3.4.3/bin/beekeeper-studio-3.4.3
lrwxrwxrwx 2 root root 93 Jan  1  1970 beekeeper-studio-3.4.3 -> /nix/store/1c3mm3pmf7a3223nrkmf273kl1zppvc0-beekeeper-studio-3.4.3/bin/beekeeper-studio-3.4.3
```
Maybe you can ping someone with darin-aarch64 to test this :)
