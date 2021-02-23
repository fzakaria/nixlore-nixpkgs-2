From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 3.0.1 -> 3.1.0
Date: Tue, 23 Feb 2021 21:07:15 +0000
Message-ID: <114169.c784513204@nixpkgs.nixlore.dev>
In-Reply-To: <114169@nixpkgs.nixlore.dev>
References: <114169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114169#issuecomment-784513204
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114169` at b378f24d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- findomain <https://gist.github.com/6f874c9aa7306ad05ed308130e29b11f>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/findomain/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
