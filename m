From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python39Packages.flit: 3.6.0 -> 3.7.1
Date: Tue, 29 Mar 2022 07:36:48 +0000
Message-ID: <165998.r924158365@nixpkgs.nixlore.dev>
In-Reply-To: <165998@nixpkgs.nixlore.dev>
References: <165998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165998#pullrequestreview-924158365
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ nix-build -A python3.pkgs.pep517
error: attribute 'format' missing

       at /home/freddy/code/other/nixpkgs_2/pkgs/development/python-modules/flit-core/default.nix:7:25:

            6|
            7| buildPythonPackage rec {
             |                         ^
            8|   pname = "flit-core";
(use '--show-trace' to show detailed location information)
```
