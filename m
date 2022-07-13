From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: security updates
Date: Wed, 13 Jul 2022 11:44:28 +0000
Message-ID: <179461.c1183118521@nixpkgs.nixlore.dev>
In-Reply-To: <179461@nixpkgs.nixlore.dev>
References: <179461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179461#issuecomment-1183118521
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is causing error for nixpkgs-review:

```shell
$ nix-env -f $PWD -qaP
error: attribute 'aarch64-darwin' missing

       at /Volumes/Data/nixpkgs/pkgs/applications/networking/cluster/hadoop/default.nix:32:17:

           31|       inherit pname jdk libPatches untarDir openssl;
           32|       version = versions.${stdenv.system};
             |                 ^
           33|       src = fetchurl {
(use '--show-trace' to show detailed location information)
```
