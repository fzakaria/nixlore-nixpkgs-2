From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapnik: fix missing proj and libxml2 support
Date: Tue, 11 May 2021 20:27:19 +0000
Message-ID: <122610.c839135235@nixpkgs.nixlore.dev>
In-Reply-To: <122610@nixpkgs.nixlore.dev>
References: <122610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122610#issuecomment-839135235
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122610` at beed9092 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- python38Packages.python-mapnik
- python39Packages.python-mapnik

  5 packages built successfully:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- mapnik
- osmscout-server
- perl530Packages.Tirex
- perl532Packages.Tirex

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mapnik/default.nix:97:5:
```
   |
97 |     license = licenses.lgpl21;
   |     ^
```
