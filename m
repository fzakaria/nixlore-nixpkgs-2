From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-touchpad: init at 1.0.1
Date: Thu, 22 Apr 2021 00:55:40 +0000
Message-ID: <120127.c824459218@nixpkgs.nixlore.dev>
In-Reply-To: <120127@nixpkgs.nixlore.dev>
References: <120127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120127#issuecomment-824459218
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120127` at d8abbf3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- remote-touchpad

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/inputmethods/remote-touchpad/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 120127` at ef867496 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- remote-touchpad
