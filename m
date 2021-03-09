From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 20.3 -> 21.1
Date: Tue, 09 Mar 2021 17:56:13 +0000
Message-ID: <115561.c794234460@nixpkgs.nixlore.dev>
In-Reply-To: <115561@nixpkgs.nixlore.dev>
References: <115561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115561#issuecomment-794234460
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115561` at 158252e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- snd <https://gist.github.com/4f48dc65caad5ca91d43e198f7126047>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/snd/default.nix:26:5:
```
   |
26 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
