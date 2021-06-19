From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] Bluejeans: Add update script and 2.21.3.2 -> 2.22.0.87
Date: Sat, 19 Jun 2021 06:23:03 +0000
Message-ID: <127360.c864363471@nixpkgs.nixlore.dev>
In-Reply-To: <127360@nixpkgs.nixlore.dev>
References: <127360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127360#issuecomment-864363471
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127360` at b587c988 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bluejeans-gui

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/instant-messengers/bluejeans/default.nix:131:5:
```
    |
131 |     maintainers = with maintainers; [ ];
    |     ^
```
