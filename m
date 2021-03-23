From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cypari2: 2.1.1 -> 2.1.2
Date: Tue, 23 Mar 2021 20:49:28 +0000
Message-ID: <117401.c805244500@nixpkgs.nixlore.dev>
In-Reply-To: <117401@nixpkgs.nixlore.dev>
References: <117401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117401#issuecomment-805244500
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117401` at 7baac43e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  2 packages built successfully:

- python38Packages.cypari2
- python39Packages.cypari2

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/cypari2/default.nix:51:5:
```
   |
51 |     license = licenses.gpl2;
   |     ^
```
