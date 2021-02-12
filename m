From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bshapr: 0.9 -> 0.10
Date: Fri, 12 Feb 2021 06:04:43 +0000
Message-ID: <112858.c777996279@nixpkgs.nixlore.dev>
In-Reply-To: <112858@nixpkgs.nixlore.dev>
References: <112858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112858#issuecomment-777996279
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112858` at 1287374c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bshapr <https://gist.github.com/ea9b3a8f01c581d29e78a54c134679ca>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bshapr/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
