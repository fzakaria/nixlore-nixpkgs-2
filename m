From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbibtex: init at 0.9.2
Date: Sun, 07 Feb 2021 12:24:08 +0000
Message-ID: <112296.c774665955@nixpkgs.nixlore.dev>
In-Reply-To: <112296@nixpkgs.nixlore.dev>
References: <112296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112296#issuecomment-774665955
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112296` at a4294dc6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kbibtex <https://gist.github.com/d5e74e7bd6b5d0f1859f015f7363f86a>

  1 warning produced:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/kbibtex/default.nix:71:5:
```
   |
71 |     license = licenses.gpl2;
   |     ^
```
