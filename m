From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-whatsapp: 0.1.7 -> 0.1.8
Date: Sat, 07 Aug 2021 13:14:30 +0000
Message-ID: <133015.c894653697@nixpkgs.nixlore.dev>
In-Reply-To: <133015@nixpkgs.nixlore.dev>
References: <133015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133015#issuecomment-894653697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133015` at bb550a67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mautrix-whatsapp

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/mautrix-whatsapp/default.nix:25:5:
```
   |
25 |     license = licenses.agpl3;
   |     ^
```
