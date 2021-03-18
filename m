From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsequencer: 1.8.6 -> 1.8.8
Date: Thu, 18 Mar 2021 01:04:32 +0000
Message-ID: <116688.c801540007@nixpkgs.nixlore.dev>
In-Reply-To: <116688@nixpkgs.nixlore.dev>
References: <116688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116688#issuecomment-801540007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116688` at e1edf255 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bsequencer <https://gist.github.com/3123d9c1ab8bda47aa4918caa0f0cdb3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bsequencer/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
