From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beats: init at 1.0
Date: Mon, 21 Jun 2021 16:24:21 +0000
Message-ID: <127676.c865173858@nixpkgs.nixlore.dev>
In-Reply-To: <127676@nixpkgs.nixlore.dev>
References: <127676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127676#issuecomment-865173858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127676` at 7a41e250 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- beats

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/beats/default.nix:18:5:
```
   |
18 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 127676` at 00c18282 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- beats
