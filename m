From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: unstable-2021-05-15 -> unstable-2021-05-20
Date: Wed, 09 Jun 2021 05:02:30 +0000
Message-ID: <126273.c857374471@nixpkgs.nixlore.dev>
In-Reply-To: <126273@nixpkgs.nixlore.dev>
References: <126273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126273#issuecomment-857374471
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126273` at 88262855 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fancy-motd

  1 suggestion:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/system/fancy-motd/default.nix:14:3:
```
   |
14 |   buildInputs = [ bc curl figlet fortune gawk iproute2 ];
   |   ^
```
--------

Result of `nixpkgs-review pr 126273` at 88262855 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fancy-motd
