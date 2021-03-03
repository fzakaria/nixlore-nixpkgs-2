From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drone-runner-exec: init at unstable-2020-04-19
Date: Wed, 03 Mar 2021 17:40:54 +0000
Message-ID: <115003.c789924647@nixpkgs.nixlore.dev>
In-Reply-To: <115003@nixpkgs.nixlore.dev>
References: <115003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115003#issuecomment-789924647
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115003` at bd691a87 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- drone-runner-exec <https://gist.github.com/3ec2a759e0b0d410933d2b732e54f615>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 115003` at bd691a87 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- drone-runner-exec <https://gist.github.com/b508915dbebc4f05c78bfcd5a0f08b01>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
