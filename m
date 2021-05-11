From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ejabberd: 20.12 -> 21.04
Date: Tue, 11 May 2021 12:16:55 +0000
Message-ID: <122569.c838374558@nixpkgs.nixlore.dev>
In-Reply-To: <122569@nixpkgs.nixlore.dev>
References: <122569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122569#issuecomment-838374558
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122569` at f04448c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ejabberd

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/xmpp/ejabberd/default.nix:115:5:
```
    |
115 |     license = licenses.gpl2;
    |     ^
```
--------

Result of `nixpkgs-review pr 122569` at f04448c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ejabberd
