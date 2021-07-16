From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssss: 0.5 -> 0.5.7
Date: Fri, 16 Jul 2021 20:41:00 +0000
Message-ID: <130386.c881706095@nixpkgs.nixlore.dev>
In-Reply-To: <130386@nixpkgs.nixlore.dev>
References: <130386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130386#issuecomment-881706095
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130386` at 5a13a8fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ssss

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/ssss/default.nix:43:5:
```
   |
43 |     maintainers = with maintainers; [ ];
   |     ^
```
