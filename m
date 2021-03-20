From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsbep: 0.1.0 -> 0.2.0
Date: Sat, 20 Mar 2021 21:12:47 +0000
Message-ID: <117058.c803463941@nixpkgs.nixlore.dev>
In-Reply-To: <117058@nixpkgs.nixlore.dev>
References: <117058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117058#issuecomment-803463941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117058` at ff439147 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rsbep <https://gist.github.com/fb7053771d1490ee3c31418693696ff4>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/backup/rsbep/default.nix:42:5:
```
   |
42 |     license = licenses.gpl3;
   |     ^
```
