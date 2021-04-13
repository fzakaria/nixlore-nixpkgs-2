From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-planner: 2.5.7 -> 2.6.9
Date: Tue, 13 Apr 2021 15:41:11 +0000
Message-ID: <119339.c818837173@nixpkgs.nixlore.dev>
In-Reply-To: <119339@nixpkgs.nixlore.dev>
References: <119339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119339#issuecomment-818837173
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119339` at e59e979c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elementary-planner

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/elementary-planner/default.nix:80:5:
```
   |
80 |     license = licenses.gpl3;
   |     ^
```
