From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlwg: 0.6.4 -> 0.7.3
Date: Sat, 26 Nov 2022 17:45:41 +0000
Message-ID: <203014.c1328086980@nixpkgs.nixlore.dev>
In-Reply-To: <203014@nixpkgs.nixlore.dev>
References: <203014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203014#issuecomment-1328086980
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks right to me

```console
[nix-shell:~/.cache/nixpkgs-review/pr-203014/results/tlwg]$ tree
.
└── share
    ├── fontconfig
    │   └── conf.avail
    │       ├── 64-01-tlwg-kinnari.conf
    │       ├── 64-02-tlwg-norasi.conf
    │       ├── 64-10-tlwg-loma.conf
    │       ├── 64-11-tlwg-waree.conf
    │       ├── 64-13-tlwg-garuda.conf
    │       ├── 64-14-tlwg-umpush.conf
    │       ├── 64-15-laksaman.conf
    │       ├── 64-21-tlwg-typo.conf
    │       ├── 64-22-tlwg-typist.conf
    │       ├── 64-23-tlwg-mono.conf
    │       ├── 89-tlwg-garuda-synthetic.conf
    │       ├── 89-tlwg-kinnari-synthetic.conf
    │       ├── 89-tlwg-laksaman-synthetic.conf
    │       └── 89-tlwg-umpush-synthetic.conf
    └── fonts
        └── opentype
            └── thai
                ├── Garuda-BoldOblique.otf
                ├── Garuda-Bold.otf
                ├── Garuda-Oblique.otf
                ├── Garuda.otf
                ├── Kinnari-BoldItalic.otf
                ├── Kinnari-BoldOblique.otf
                ├── Kinnari-Bold.otf
                ├── Kinnari-Italic.otf
                ├── Kinnari-Oblique.otf
                ├── Kinnari.otf
                ├── Laksaman-BoldItalic.otf
                ├── Laksaman-Bold.otf
                ├── Laksaman-Italic.otf
                ├── Laksaman.otf
                ├── Loma-BoldOblique.otf
                ├── Loma-Bold.otf
                ├── Loma-Oblique.otf
                ├── Loma.otf
                ├── Norasi-BoldItalic.otf
                ├── Norasi-BoldOblique.otf
                ├── Norasi-Bold.otf
                ├── Norasi-Italic.otf
                ├── Norasi-Oblique.otf
                ├── Norasi.otf
                ├── Purisa-BoldOblique.otf
                ├── Purisa-Bold.otf
                ├── Purisa-Oblique.otf
                ├── Purisa.otf
                ├── Sawasdee-BoldOblique.otf
                ├── Sawasdee-Bold.otf
                ├── Sawasdee-Oblique.otf
                ├── Sawasdee.otf
                ├── TlwgMono-BoldOblique.otf
                ├── TlwgMono-Bold.otf
                ├── TlwgMono-Oblique.otf
                ├── TlwgMono.otf
                ├── TlwgTypewriter-BoldOblique.otf
                ├── TlwgTypewriter-Bold.otf
                ├── TlwgTypewriter-Oblique.otf
                ├── TlwgTypewriter.otf
                ├── TlwgTypist-BoldOblique.otf
                ├── TlwgTypist-Bold.otf
                ├── TlwgTypist-Oblique.otf
                ├── TlwgTypist.otf
                ├── TlwgTypo-BoldOblique.otf
                ├── TlwgTypo-Bold.otf
                ├── TlwgTypo-Oblique.otf
                ├── TlwgTypo.otf
                ├── Umpush-BoldOblique.otf
                ├── Umpush-Bold.otf
                ├── Umpush-LightOblique.otf
                ├── Umpush-Light.otf
                ├── Umpush-Oblique.otf
                ├── Umpush.otf
                ├── Waree-BoldOblique.otf
                ├── Waree-Bold.otf
                ├── Waree-Oblique.otf
                └── Waree.otf
```
