From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmpmail: init at master
Date: Fri, 16 Apr 2021 19:39:50 +0000
Message-ID: <119653.c821520258@nixpkgs.nixlore.dev>
In-Reply-To: <119653@nixpkgs.nixlore.dev>
References: <119653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119653#issuecomment-821520258
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119653` at 46ec3c58 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tmpmail

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/networking/tmpmail/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, stdenvNoCC, w3m, curl, jq, makeWrapper}:
  |        ^
```
