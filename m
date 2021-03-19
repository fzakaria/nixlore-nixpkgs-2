From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 20.2.5 -> 21.3.2
Date: Fri, 19 Mar 2021 22:52:25 +0000
Message-ID: <116983.c803177730@nixpkgs.nixlore.dev>
In-Reply-To: <116983@nixpkgs.nixlore.dev>
References: <116983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116983#issuecomment-803177730
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116983` at 65b9f555 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qownnotes <https://gist.github.com/4ee9b3ff978333469ae34547d0c5e832>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/office/qownnotes/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
