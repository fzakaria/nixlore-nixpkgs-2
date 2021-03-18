From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.3.6 -> 2.3.7
Date: Thu, 18 Mar 2021 08:11:58 +0000
Message-ID: <116708.c801721466@nixpkgs.nixlore.dev>
In-Reply-To: <116708@nixpkgs.nixlore.dev>
References: <116708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116708#issuecomment-801721466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116708` at cfb3b50e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- haproxy <https://gist.github.com/db234b744ec49369bdaefdc8908fbdd3>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/haproxy/default.nix:67:5:
```
   |
67 |     license = licenses.gpl2;
   |     ^
```
