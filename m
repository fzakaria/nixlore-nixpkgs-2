From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build(deps): bump technote-space/get-diff-action from v2.0.2 to v2.0.3
Date: Mon, 03 Aug 2020 09:52:27 +0000
Message-ID: <94593.rc464311882@nixpkgs.nixlore.dev>
In-Reply-To: <94593.rc464260727@nixpkgs.nixlore.dev>
References: <94593@nixpkgs.nixlore.dev> <94593.rc464260727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94593#discussion_r464311882
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -10,6 +10,8 @@ jobs:
>      runs-on: ubuntu-latest
>      steps:
>      - uses: actions/checkout@v2
> +      with:
> +        fetch-depth: 0

I can't find the original but quick scan (excluding nix & json files) shows:

```
77ff01cf186e  1.0MiB pkgs/stdenv/linux/tools/bash
ff689f7e31a9  1.7MiB pkgs/stdenv/nix-linux-static/bash-static/bash-2.05b-static.tar.gz
f57b203eee2c  2.6MiB pkgs/stdenv/nix-linux-static/gcc-static/gcc-3.3.4-static.tar.gz
c7207aec8964  3.5MiB pkgs/os-specific/linux/blcr/fixes.patch
dc1d9b1f1784   39MiB pkgs/stdenv/linux/bootstrap-tools.cpio.bz2
```
