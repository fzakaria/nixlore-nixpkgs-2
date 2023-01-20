From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Fri, 20 Jan 2023 19:56:07 +0000
Message-ID: <204287.c1398863352@nixpkgs.nixlore.dev>
In-Reply-To: <204287@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#issuecomment-1398863352
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes this error:
```
error: infinite recursion encountered

       at /home/user/works/src-nix/nixpkgs/pkgs/top-level/all-packages.nix:20695:3:

        20694|
        20695|   libdevil-nox = libdevil.override {
             |   ^
        20696|     inherit (darwin.apple_sdk.frameworks) OpenGL;
(use '--show-trace' to show detailed location information)
```
