From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zbar: 0.23.1 -> 0.23.90
Date: Thu, 18 Feb 2021 20:17:23 +0000
Message-ID: <113638.c781609175@nixpkgs.nixlore.dev>
In-Reply-To: <113638@nixpkgs.nixlore.dev>
References: <113638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113638#issuecomment-781609175
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113638` at 0172521d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- gnome-keysign <https://gist.github.com/d1fca7e7f0e860ffc0955d47c3ec9763>
- zbar <https://gist.github.com/d4cf2cace600a3ef469a846b0e2b51b2>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/zbar/default.nix:93:5:
```
   |
93 |     license = licenses.lgpl21;
   |     ^
```
