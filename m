From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkstyle: 8.40 -> 8.41
Date: Thu, 04 Mar 2021 13:51:31 +0000
Message-ID: <115078.c790632183@nixpkgs.nixlore.dev>
In-Reply-To: <115078@nixpkgs.nixlore.dev>
References: <115078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115078#issuecomment-790632183
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115078` at 6806f650 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- checkstyle <https://gist.github.com/461e136a299782ab838dd60a14b91d36>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/tools/analysis/checkstyle/default.nix:33:5:
```
   |
33 |     license = licenses.lgpl21;
   |     ^
```
