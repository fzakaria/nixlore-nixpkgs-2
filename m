From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: 1.3.3 -> 1.4.0
Date: Tue, 16 Feb 2021 06:19:15 +0000
Message-ID: <113266.c779612000@nixpkgs.nixlore.dev>
In-Reply-To: <113266@nixpkgs.nixlore.dev>
References: <113266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113266#issuecomment-779612000
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113266` at 8b3d6b8d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- gifski <https://gist.github.com/9f733fe87a1e5f3527f3f0e62451965e>
- peek <https://gist.github.com/56d88313f6ca979d2825cb7447bbd060>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/gifski/default.nix:21:5:
```
   |
21 |     license = licenses.agpl3;
   |     ^
```
