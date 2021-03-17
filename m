From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.17 -> 1.20
Date: Wed, 17 Mar 2021 07:03:47 +0000
Message-ID: <116588.c800848978@nixpkgs.nixlore.dev>
In-Reply-To: <116588@nixpkgs.nixlore.dev>
References: <116588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116588#issuecomment-800848978
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116588` at e71a1b9e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pahole <https://gist.github.com/917f1580e8d25697a12c4b69a28848f7>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/pahole/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
