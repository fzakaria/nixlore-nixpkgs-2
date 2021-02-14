From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formiko: init at 1.4.3
Date: Sun, 14 Feb 2021 19:09:05 +0000
Message-ID: <113141.c778825684@nixpkgs.nixlore.dev>
In-Reply-To: <113141@nixpkgs.nixlore.dev>
References: <113141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113141#issuecomment-778825684
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113141` at 87f66aba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- formiko <https://gist.github.com/30a56865b1868b71b5a3f0298668c5c6>

  3 suggestions:

- warning: unused-argument

Unused argument: `pkg-config`.
Near pkgs/applications/editors/formiko/default.nix:8:3:
```
  |
8 | , pkg-config
  |   ^
```
- warning: unused-argument

Unused argument: `python3`.
Near pkgs/applications/editors/formiko/default.nix:5:3:
```
  |
5 | , python3
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/editors/formiko/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
