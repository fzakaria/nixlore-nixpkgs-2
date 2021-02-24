From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pg8000: 1.16.6 -> 1.17.0
Date: Wed, 24 Feb 2021 08:53:22 +0000
Message-ID: <114216.c784915537@nixpkgs.nixlore.dev>
In-Reply-To: <114216@nixpkgs.nixlore.dev>
References: <114216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114216#issuecomment-784915537
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114216` at 8fbf7477 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python37Packages.pg8000 <https://gist.github.com/127dc5a3c7c6480025879798f488370a>
- python37Packages.testing-postgresql <https://gist.github.com/6ee2d97363256d8786303e37bcbb3feb>
- python38Packages.pg8000 <https://gist.github.com/76081f1b214e7e6caf97ae0f85035ca0>
- python38Packages.testing-postgresql <https://gist.github.com/f4ecb57228cb920f0ca0df65be61f4bf>
- python39Packages.pg8000 <https://gist.github.com/f29dcea84e77bf18fdef1e9150c85bc9>
- python39Packages.testing-postgresql <https://gist.github.com/46d76577a21ab227b38bfc12559c7942>

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/python-modules/pg8000/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
