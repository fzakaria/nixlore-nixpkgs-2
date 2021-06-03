From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] vocal: fix build
Date: Thu, 03 Jun 2021 16:27:53 +0000
Message-ID: <125515.c854006385@nixpkgs.nixlore.dev>
In-Reply-To: <125515@nixpkgs.nixlore.dev>
References: <125515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125515#issuecomment-854006385
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125515` at c1227015 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vocal

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/vocal/default.nix:89:5:
```
   |
89 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 125515` at c1227015 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vocal
