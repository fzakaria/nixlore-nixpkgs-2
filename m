From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.6.13 -> 2.6.14
Date: Tue, 16 Mar 2021 01:52:52 +0000
Message-ID: <116492.c799882415@nixpkgs.nixlore.dev>
In-Reply-To: <116492@nixpkgs.nixlore.dev>
References: <116492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116492#issuecomment-799882415
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116492` at 638769ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- dar <https://gist.github.com/e3d2c9562de2064b1ebead838bc8a07e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/dar/default.nix:48:5:
```
   |
48 |     license = licenses.gpl2;
   |     ^
```
