From: "quetz" <quetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build
Date: Fri, 15 Jan 2021 20:10:02 +0000
Message-ID: <109420.c761172685@nixpkgs.nixlore.dev>
In-Reply-To: <109420@nixpkgs.nixlore.dev>
References: <109420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109420#issuecomment-761172685
X-GitHub-Login: quetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `dockerTools.tarsum`

```
nix-build -A pkgs.dockerTools.tarsum
error: attribute 'moby' missing, at /Users/qz/src/nixpkgs/pkgs/build-support/docker/default.nix:123:14
(use '--show-trace' to show detailed location information)
```
