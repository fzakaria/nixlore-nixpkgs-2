From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bslizr: 1.2.8 -> 1.2.10
Date: Fri, 12 Feb 2021 06:25:50 +0000
Message-ID: <112861.c778004454@nixpkgs.nixlore.dev>
In-Reply-To: <112861@nixpkgs.nixlore.dev>
References: <112861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112861#issuecomment-778004454
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112861` at 6053f46f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bslizr <https://gist.github.com/6309540d5560f3b1ffb303091f76d9b6>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bslizr/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
