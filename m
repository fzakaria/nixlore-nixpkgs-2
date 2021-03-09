From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.4.2 -> 1.4.4
Date: Tue, 09 Mar 2021 09:48:07 +0000
Message-ID: <115494.c793637038@nixpkgs.nixlore.dev>
In-Reply-To: <115494@nixpkgs.nixlore.dev>
References: <115494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115494#issuecomment-793637038
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115494` at 39dad735 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qmmp <https://gist.github.com/515feb919a57650c805cb11433cd8b10>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/qmmp/default.nix:57:5:
```
   |
57 |     license = licenses.gpl2;
   |     ^
```
