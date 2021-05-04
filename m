From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rec: init at 0.5.2
Date: Tue, 04 May 2021 15:25:29 +0000
Message-ID: <121699.c832029379@nixpkgs.nixlore.dev>
In-Reply-To: <121699@nixpkgs.nixlore.dev>
References: <121699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121699#issuecomment-832029379
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121699` at ce93a342 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- t-rec

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/t-rec/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 121699` at ce93a342 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- t-rec
