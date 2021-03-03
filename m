From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: 0.5.0 -> 0.5.1
Date: Wed, 03 Mar 2021 05:17:14 +0000
Message-ID: <114936.c789438164@nixpkgs.nixlore.dev>
In-Reply-To: <114936@nixpkgs.nixlore.dev>
References: <114936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114936#issuecomment-789438164
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114936` at 67c224a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- lightdm-mini-greeter <https://gist.github.com/5718101c7ae4a26cbf3700b1f06854d4>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/display-managers/lightdm-mini-greeter/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
