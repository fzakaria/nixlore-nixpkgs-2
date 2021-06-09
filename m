From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-tumblr-gdpr: 2.1 -> 2.2
Date: Wed, 09 Jun 2021 20:12:11 +0000
Message-ID: <126396.c858069281@nixpkgs.nixlore.dev>
In-Reply-To: <126396@nixpkgs.nixlore.dev>
References: <126396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126396#issuecomment-858069281
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126396` at dc75ed2f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tt-rss-plugin-tumblr-gdpr

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix:27:5:
```
   |
27 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 126396` at 9d920277 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tt-rss-plugin-tumblr-gdpr
