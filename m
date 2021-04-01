From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documize-community: 3.8.2 -> 3.9.0
Date: Thu, 01 Apr 2021 07:27:38 +0000
Message-ID: <118203.c811707062@nixpkgs.nixlore.dev>
In-Reply-To: <118203@nixpkgs.nixlore.dev>
References: <118203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118203#issuecomment-811707062
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118203` at 80a084dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- documize-community

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/documize-community/default.nix:35:5:
```
   |
35 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 118203` at 80a084dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- documize-community

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/documize-community/default.nix:35:5:
```
   |
35 |     license = licenses.agpl3;
   |     ^
```
