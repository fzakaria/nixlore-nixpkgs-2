From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhythmbox: add support for more features (depend on more libraries)
Date: Tue, 13 Jul 2021 18:58:37 +0000
Message-ID: <130118.c879324776@nixpkgs.nixlore.dev>
In-Reply-To: <130118@nixpkgs.nixlore.dev>
References: <130118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130118#issuecomment-879324776
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130118` at 0d2022ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rhythmbox (gnome.rhythmbox)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/rhythmbox/default.nix:104:5:
```
    |
104 |     license = licenses.gpl2;
    |     ^
```
--------

Result of `nixpkgs-review pr 130118` at 0d2022ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rhythmbox (gnome.rhythmbox)
