From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svxlink: 19.09.1 -> 19.09.2
Date: Sat, 13 Mar 2021 15:19:15 +0000
Message-ID: <116204.c798498921@nixpkgs.nixlore.dev>
In-Reply-To: <116204@nixpkgs.nixlore.dev>
References: <116204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116204#issuecomment-798498921
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116204` at 94942626 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- svxlink <https://gist.github.com/8a1294928c668851e4e4c62d72c5ff6f>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/radio/svxlink/default.nix:66:5:
```
   |
66 |     license = with licenses; [ gpl2 ];
   |     ^
```
