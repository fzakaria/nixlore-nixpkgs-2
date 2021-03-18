From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wiki-js: init at 2.5.191
Date: Thu, 18 Mar 2021 13:47:31 +0000
Message-ID: <116738.c801943061@nixpkgs.nixlore.dev>
In-Reply-To: <116738@nixpkgs.nixlore.dev>
References: <116738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116738#issuecomment-801943061
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116738` at fcaf371d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wiki-js

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/web-apps/wiki-js/default.nix:22:5:
```
   |
22 |     license = licenses.agpl3;
   |     ^
```
