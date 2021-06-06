From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: init at 0.8.0
Date: Sun, 06 Jun 2021 01:25:55 +0000
Message-ID: <125884.c855320584@nixpkgs.nixlore.dev>
In-Reply-To: <125884@nixpkgs.nixlore.dev>
References: <125884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125884#issuecomment-855320584
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125884` at 891dd558 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kaidan
- qxmpp

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qxmpp/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 125884` at 891dd558 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- kaidan
- qxmpp

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qxmpp/default.nix:36:5:
```
   |
36 |     license = licenses.lgpl21;
   |     ^
```
