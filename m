From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.rider: 2021.1 -> 2021.1.1
Date: Wed, 14 Apr 2021 01:31:19 +0000
Message-ID: <119384.c819157728@nixpkgs.nixlore.dev>
In-Reply-To: <119384@nixpkgs.nixlore.dev>
References: <119384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119384#issuecomment-819157728
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119384` at 66fc4b01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jetbrains.rider

  1 suggestion:

- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/editors/jetbrains/default.nix:147:20:
```
    |
147 |         homepage = https://www.jetbrains.com/mps/;
    |                    ^
```
