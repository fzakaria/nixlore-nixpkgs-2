From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsequencer: 1.8.4 -> 1.8.6
Date: Fri, 12 Feb 2021 06:15:08 +0000
Message-ID: <112860.c778000509@nixpkgs.nixlore.dev>
In-Reply-To: <112860@nixpkgs.nixlore.dev>
References: <112860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112860#issuecomment-778000509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112860` at 5b9db1b3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bsequencer <https://gist.github.com/7d603be520d8fd4780527a89969c4edc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bsequencer/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
