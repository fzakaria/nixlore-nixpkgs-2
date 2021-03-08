From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.3.5 -> 2.3.6
Date: Mon, 08 Mar 2021 13:42:20 +0000
Message-ID: <115416.c792764398@nixpkgs.nixlore.dev>
In-Reply-To: <115416@nixpkgs.nixlore.dev>
References: <115416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115416#issuecomment-792764398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115416` at 759b6ffe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- haproxy <https://gist.github.com/53f01c12f4800bbd9932e8b112dc6b60>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/haproxy/default.nix:67:5:
```
   |
67 |     license = licenses.gpl2;
   |     ^
```
