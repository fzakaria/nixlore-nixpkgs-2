From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblouis: 3.16.1 -> 3.17.0
Date: Fri, 12 Mar 2021 00:04:56 +0000
Message-ID: <116006.c797138754@nixpkgs.nixlore.dev>
In-Reply-To: <116006@nixpkgs.nixlore.dev>
References: <116006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116006#issuecomment-797138754
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116006` at 821fed35 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- orca <https://gist.github.com/3a400702f5a30d23bbc1760d402b000b> (gnome3.orca)
- liblouis <https://gist.github.com/9bbf1784897215854cce41aaf7e35adf>
- pantheon.elementary-session-settings <https://gist.github.com/c45720af6ff7dd2270388c624bd7066e>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/liblouis/default.nix:64:5:
```
   |
64 |     license = licenses.lgpl21;
   |     ^
```
