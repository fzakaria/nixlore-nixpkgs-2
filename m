From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.3.4 -> 2.3.5
Date: Sun, 07 Feb 2021 12:22:13 +0000
Message-ID: <112297.c774665726@nixpkgs.nixlore.dev>
In-Reply-To: <112297@nixpkgs.nixlore.dev>
References: <112297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112297#issuecomment-774665726
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112297` at 2e3cf03a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- haproxy <https://gist.github.com/e5fa0f789bccc96374d0c3efb4fddc97>

  1 warning produced:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/haproxy/default.nix:67:5:
```
   |
67 |     license = licenses.gpl2;
   |     ^
```
