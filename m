From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Sat, 28 Nov 2020 15:34:45 +0000
Message-ID: <105233.c735245468@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-735245468
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A perl
warning: unknown setting 'extra-sandbox-paths'
these 2 derivations will be built:
  /nix/store/li1mf14aqavy7i3v93v3768ahqkxk1qh-stdenv-linux.drv
  /nix/store/9rw4di8zixd6cmvy8mzmsq12alwnvv18-perl-5.32.0.drv
warning: unknown setting 'extra-sandbox-paths'
building '/nix/store/li1mf14aqavy7i3v93v3768ahqkxk1qh-stdenv-linux.drv'...
oil: Invalid applet name 'bash'.
error: --- Error --- nix-daemon
builder for '/nix/store/li1mf14aqavy7i3v93v3768ahqkxk1qh-stdenv-linux.drv' failed with exit code 2; last 1 log lines:
  oil: Invalid applet name 'bash'.
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix-build
1 dependencies of derivation '/nix/store/9rw4di8zixd6cmvy8mzmsq12alwnvv18-perl-5.32.0.drv' failed to build
```
