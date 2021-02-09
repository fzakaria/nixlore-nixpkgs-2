From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: 0.2.15 -> 0.2.16
Date: Tue, 09 Feb 2021 10:10:03 +0000
Message-ID: <112492.c775822550@nixpkgs.nixlore.dev>
In-Reply-To: <112492@nixpkgs.nixlore.dev>
References: <112492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112492#issuecomment-775822550
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112492` at a818313d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fido2luks <https://gist.github.com/f2136a669de69bc9d1c019dcf4afc780>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/security/fido2luks/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
