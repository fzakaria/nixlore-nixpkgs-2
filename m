From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2021.12 -> 2022.12.7
Date: Mon, 30 Jan 2023 11:05:40 +0000
Message-ID: <210155.c1408419589@nixpkgs.nixlore.dev>
In-Reply-To: <210155@nixpkgs.nixlore.dev>
References: <210155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210155#issuecomment-1408419589
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now on `master`:

```bash
error: undefined variable 'mesa_drivers'

       at /home/fab/.cache/nixpkgs-review/pr-213553/nixpkgs/pkgs/tools/networking/burpsuite/default.nix:32:5:

           31|     libxkbcommon
           32|     mesa_drivers
             |     ^
           33|     nspr

       … while evaluating the attribute 'passAsFile'

       at /home/fab/.cache/nixpkgs-review/pr-213553/nixpkgs/pkgs/build-support/buildenv/default.nix:77:5:

           76|     # XXX: The size is somewhat arbitrary
           77|     passAsFile = if builtins.stringLength pkgs >= 128*1024 then [ "pkgs" ] else [ ];
[...]
```
