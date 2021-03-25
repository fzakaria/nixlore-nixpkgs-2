From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_Snapcast:_0.23.0_=E2=86=92_0.24.0;_add_a_missin?= =?utf-8?q?g_enum_value?=
Date: Thu, 25 Mar 2021 08:37:14 +0000
Message-ID: <117554.c806467211@nixpkgs.nixlore.dev>
In-Reply-To: <117554@nixpkgs.nixlore.dev>
References: <117554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117554#issuecomment-806467211
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117554` at 599e1450 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- snapcast

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/snapcast/default.nix:67:5:
```
   |
67 |     license = licenses.gpl3;
   |     ^
```
