From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: add dependency for xdg-open
Date: Sat, 08 Jul 2023 11:13:22 +0000
Message-ID: <237994.r1520693338@nixpkgs.nixlore.dev>
In-Reply-To: <237994@nixpkgs.nixlore.dev>
References: <237994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237994#pullrequestreview-1520693338
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

for some reason this fails to evaluate
```
error: attribute 'xdg-open' missing

       at /home/symphorien/src/nixpkgs/nixos/modules/services/printing/cupsd.nix:5:4:

            4|
            5| let
             |    ^
            6|
(use '--show-trace' to show detailed location information)
```
