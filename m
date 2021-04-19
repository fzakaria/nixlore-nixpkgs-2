From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: init at 0.2.6
Date: Mon, 19 Apr 2021 20:19:39 +0000
Message-ID: <119852.r639257517@nixpkgs.nixlore.dev>
In-Reply-To: <119852@nixpkgs.nixlore.dev>
References: <119852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119852#pullrequestreview-639257517
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some suggestions to make it build & run on Darwin. You should also prolly run it through `nixpkgs-fmt` or at least manually reformat the first line into multiple lines, e.g.:

```nix
{ lib
, stdenv
, blablabla
}:

rustPlatform.buildRustPackage rec {
```
