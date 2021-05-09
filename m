From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2djvu: unbreak
Date: Sun, 09 May 2021 19:46:12 +0000
Message-ID: <122377.c835872896@nixpkgs.nixlore.dev>
In-Reply-To: <122377@nixpkgs.nixlore.dev>
References: <122377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122377#issuecomment-835872896
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122377` at a747ac9a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pdf2djvu

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/typesetting/pdf2djvu/default.nix:68:5:
```
   |
68 |     license = licenses.gpl2;
   |     ^
```
