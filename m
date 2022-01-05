From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: disable CGO, set ldflags
Date: Wed, 05 Jan 2022 00:48:08 +0000
Message-ID: <153345.c1005287337@nixpkgs.nixlore.dev>
In-Reply-To: <153345@nixpkgs.nixlore.dev>
References: <153345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153345#issuecomment-1005287337
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a weird error with nixpkgs-review:
```
$ nix-shell /home/zimbatm/.cache/nixpkgs-review/pr-153345-3/shell.nix
this derivation will be built:
  /nix/store/9v9vz5xmqxvzyslvckb6w0nphcvjmahg-env.drv
building '/nix/store/9v9vz5xmqxvzyslvckb6w0nphcvjmahg-env.drv'...
error: The store path /nix/store/zn1pyfz2ia166qbz558x3ak8jarhjs8l-terraform-plugin-test is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/lf2djfrfli98wn204v5dj6r04hj901f3-builder.pl line 122.
error: builder for '/nix/store/9v9vz5xmqxvzyslvckb6w0nphcvjmahg-env.drv' failed with exit code 2;
       last 1 log lines:
       > error: The store path /nix/store/zn1pyfz2ia166qbz558x3ak8jarhjs8l-terraform-plugin-test is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/lf2djfrfli98wn204v5dj6r04hj901f3-builder.pl line 122.
       For full logs, run 'nix log /nix/store/9v9vz5xmqxvzyslvckb6w0nphcvjmahg-env.drv'.
```
