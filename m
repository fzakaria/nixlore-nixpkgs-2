From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprettify: init at 0.3.7
Date: Wed, 18 Aug 2021 01:20:16 +0000
Message-ID: <134423.c900740682@nixpkgs.nixlore.dev>
In-Reply-To: <134423@nixpkgs.nixlore.dev>
References: <134423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134423#issuecomment-900740682
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134423` at 05bab87c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fprettify

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenvNoCC`.
Near pkgs/development/tools/fprettify/default.nix:1:8:
```
  |
1 | { lib, stdenvNoCC, python3Packages, fetchFromGitHub }:
  |        ^
```
