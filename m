From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Sat, 28 Nov 2020 21:51:37 +0000
Message-ID: <105233.c735294881@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-735294881
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A perl
this derivation will be built:
  /nix/store/02rda66hvdjar8x6rkqhf3g3sy789v00-perl-5.32.0.drv
warning: unknown setting 'extra-sandbox-paths'
building '/nix/store/02rda66hvdjar8x6rkqhf3g3sy789v00-perl-5.32.0.drv'...
type: 'preHook' not found
type: 'addInputsHook' not found
      local -ri hostOffset="$2"
            ^~~
/nix/store/pbx08z51536fi4fp09k8rbqqj9j2d1zr-stdenv-linux/setup:356: 'local' doesn't accept flag -i
      local -ri hostOffset="$2"
      ^~~~~
/nix/store/pbx08z51536fi4fp09k8rbqqj9j2d1zr-stdenv-linux/setup:356: fatal: Exiting with status 2 (command in PID 1)
  source $stdenv/setup
  ^~~~~~
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh:1: fatal: Exiting with status 2 (command in PID 1)
type: 'failureHook' not found
error: --- Error ------------------------------------------------------------------- nix-build
builder for '/nix/store/02rda66hvdjar8x6rkqhf3g3sy789v00-perl-5.32.0.drv' failed with exit code 2; last 10 log lines:
        local -ri hostOffset="$2"
              ^~~
  /nix/store/pbx08z51536fi4fp09k8rbqqj9j2d1zr-stdenv-linux/setup:356: 'local' doesn't accept flag -i
        local -ri hostOffset="$2"
        ^~~~~
  /nix/store/pbx08z51536fi4fp09k8rbqqj9j2d1zr-stdenv-linux/setup:356: fatal: Exiting with status 2 (command in PID 1)
    source $stdenv/setup
    ^~~~~~
  /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh:1: fatal: Exiting with status 2 (command in PID 1)
  type: 'failureHook' not found
```
