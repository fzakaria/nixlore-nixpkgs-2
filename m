From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Fri, 25 Mar 2022 12:37:42 +0000
Message-ID: <152348.c1078989276@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1078989276
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your efforts @mikroskeem!, the build is failing on me due to `mesonFlags` being duplicated in the `vte` derivation.

```
error: attribute 'mesonFlags' already defined at /Users/ereslibre/.cache/nixpkgs-review/pr-152348-2/nixpkgs/pkgs/development/libraries/vte/default.nix:79:3
```
