From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asterisk: 13.38.0 -> 13.38.2, 16.15.0 -> 16.17.0, 17.9.0 -> 17.9.3, 18.1.0 -> 18.3.0
Date: Sun, 18 Apr 2021 12:51:17 +0000
Message-ID: <119789.c821987077@nixpkgs.nixlore.dev>
In-Reply-To: <119789@nixpkgs.nixlore.dev>
References: <119789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119789#issuecomment-821987077
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119789` at 4e5c539c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- asterisk (asterisk-lts ,asterisk-stable ,asterisk_18)
- asterisk-module-sccp
- asterisk_13
- asterisk_16
- asterisk_17

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/asterisk/default.nix:77:7:
```
   |
77 |       license = licenses.gpl2;
   |       ^
```
