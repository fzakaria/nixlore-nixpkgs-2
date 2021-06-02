From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vocal: fix build
Date: Wed, 02 Jun 2021 15:46:53 +0000
Message-ID: <125386.c853139510@nixpkgs.nixlore.dev>
In-Reply-To: <125386@nixpkgs.nixlore.dev>
References: <125386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125386#issuecomment-853139510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125386` at 07e6d1c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vocal

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/vocal/default.nix:91:5:
```
   |
91 |     maintainers = with maintainers; [ ];
   |     ^
```
