From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: enable pie
Date: Sun, 23 May 2021 20:43:15 +0000
Message-ID: <124191.c846621912@nixpkgs.nixlore.dev>
In-Reply-To: <124191@nixpkgs.nixlore.dev>
References: <124191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124191#issuecomment-846621912
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124191` at 63705502 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- weechat
- weechat-unwrapped

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/irc/weechat/default.nix:81:9:
```
   |
81 |         license = lib.licenses.gpl3;
   |         ^
```
--------

Result of `nixpkgs-review pr 124191` at 63705502 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- weechat
- weechat-unwrapped
