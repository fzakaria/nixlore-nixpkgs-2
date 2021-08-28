From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] root: 6.24.02 -> 6.24.06
Date: Sat, 28 Aug 2021 14:25:11 +0000
Message-ID: <136016.c907633582@nixpkgs.nixlore.dev>
In-Reply-To: <136016@nixpkgs.nixlore.dev>
References: <136016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136016#issuecomment-907633582
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136016` at 5ef09705 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- hepmc3
- python38Packages.hepmc3
- python39Packages.hepmc3
- yoda-with-root

  1 package built successfully:

- root

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/science/misc/root/default.nix:182:5:
```
    |
182 |     license = licenses.lgpl21;
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/misc/root/default.nix:76:5:
```
   |
76 |     ./sw_vers.patch
   |     ^
```
