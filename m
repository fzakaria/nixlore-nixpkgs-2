From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 11 Mar 2021 22:49:19 +0000
Message-ID: <115841.c797101778@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#issuecomment-797101778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure what is happening here:

```
nixpkgs-review pr 115841 -p nix -p aws-sdk-cpp -p procps-ng -p util-linux -p pcsclite -p lvm2 -p argp-standalone -p libsmbios

...

error: --- ParseError ---------------------------------------------------------------------------------------------------------------------------------------------------- nixat: (23:5) in file: /home/hotpi/.cache/nixpkgs-review/pr-115841-4/nixpkgs/pkgs/os-specific/windows/mcfgthreads/default.nix

    22|     substituteInPlace Makefile.am --replace '-Werror' ''
    23|   '';
      |     ^
    24|

syntax error, unexpected end of file, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command eval --json --impure --expr (import /nix/store/v9bjqm0wzg71cq0cgcwsc5s4fj5mb5j4-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix /run/user/1000/tmpnmnks6ui) failed to run, /run/user/1000/tmpnmnks6ui was stored inspection
https://github.com/NixOS/nixpkgs/pull/115841 failed to build
```
