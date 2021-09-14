From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sayonara: 1.6.0-beta7 -> 1.7.0-stable3
Date: Tue, 14 Sep 2021 12:20:33 +0000
Message-ID: <137752.c919096897@nixpkgs.nixlore.dev>
In-Reply-To: <137752@nixpkgs.nixlore.dev>
References: <137752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137752#issuecomment-919096897
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137752` at 4d25b19c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sayonara

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/sayonara/default.nix:74:5:
```
   |
74 |     license = licenses.gpl3;
   |     ^
```
