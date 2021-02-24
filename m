From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpflow: 1.5.2 -> 1.6.1
Date: Wed, 24 Feb 2021 18:42:30 +0000
Message-ID: <114262.c785289792@nixpkgs.nixlore.dev>
In-Reply-To: <114262@nixpkgs.nixlore.dev>
References: <114262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114262#issuecomment-785289792
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114262` at 682696de run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tcpflow <https://gist.github.com/4f475dae8914f51de7cd7a6b31b9c619>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/tcpflow/default.nix:42:5:
```
   |
42 |     license     = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114262` at 682696de run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tcpflow <https://gist.github.com/fd2ac4454406956946efbf8318901530>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/tcpflow/default.nix:42:5:
```
   |
42 |     license     = licenses.gpl3;
   |     ^
```
