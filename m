From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purism-ectool: init at 0.3.5
Date: Sat, 21 Aug 2021 13:37:04 +0000
Message-ID: <134999.c903117591@nixpkgs.nixlore.dev>
In-Reply-To: <134999@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999#issuecomment-903117591
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134999` at ea4302c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- purism-ectool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/purism/ectool/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
