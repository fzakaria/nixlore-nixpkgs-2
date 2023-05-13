From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Remove openssl_1_1 from fhsenv
Date: Sat, 13 May 2023 19:54:29 +0000
Message-ID: <231533.c1546739537@nixpkgs.nixlore.dev>
In-Reply-To: <231533@nixpkgs.nixlore.dev>
References: <231533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231533#issuecomment-1546739537
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait nvm, protontricks isn't fixed yet - it still depends on ruby through winetricks: 
```
/nix/store/z62n56fk0v8ym2wdmg8vb13ya5176dbl-protontricks-1.10.1.drv
└───/nix/store/grvzh81wvm79ynr0dmb2jcd94ww1q2i2-winetricks-20230212.drv
    └───/nix/store/v9ahgdfs9ij8vzwg42qf2rlyw6kcvw9m-zenity-3.92.0.drv
        └───/nix/store/2vcw89szk5kyy68pmcnl8fm4r5yk0nzx-gtk4-4.10.3.drv
            └───/nix/store/0x5slp1nlqc18zmgv9mly8qb82dmlyma-gst-plugins-bad-1.22.2.drv
                └───/nix/store/0vyxa90n0n759gsmyqc6n68py29z4hd7-opencv-4.7.0.drv
                    └───/nix/store/rzybmjn8x0z81sfncvv7qxvfhf2b580w-ocl-icd-2.3.1.drv
                        └───/nix/store/003072k7hbmgjylhg1ry36679mw77013-ruby-3.1.4.drv
                            └───/nix/store/fyglhlcvcagcbrk38pl0xbb18in8r0cx-openssl-1.1.1t.drv
```
