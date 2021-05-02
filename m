From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheesy-cli: init at 4.0.11
Date: Sun, 02 May 2021 20:22:38 +0000
Message-ID: <121531.c830866287@nixpkgs.nixlore.dev>
In-Reply-To: <121531@nixpkgs.nixlore.dev>
References: <121531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121531#issuecomment-830866287
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121531` at f0105e98 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sheesy-cli

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/security/sheesy-cli/default.nix:45:5:
```
   |
45 |     license = with licenses; [ lgpl21 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 121531` at f0105e98 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sheesy-cli
