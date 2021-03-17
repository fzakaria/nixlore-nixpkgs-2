From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.google-cloud-logging: 2.2.0 -> 2.3.0
Date: Wed, 17 Mar 2021 01:44:53 +0000
Message-ID: <116575.c800729749@nixpkgs.nixlore.dev>
In-Reply-To: <116575@nixpkgs.nixlore.dev>
References: <116575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116575#issuecomment-800729749
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116575` at 1b85a055 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.google-cloud-error-reporting

  3 packages built successfully:

- python38Packages.google-cloud-error-reporting <https://gist.github.com/81dadcdad5045310abaede06c60a5864>
- python38Packages.google-cloud-logging <https://gist.github.com/e8a3a68ea7f32f8cfa0dd59fa8d32cae>
- python39Packages.google-cloud-logging <https://gist.github.com/08b734535fc071482c4496c9c7528dbf>

  1 suggestion:

- warning: unused-argument

Unused argument: `webapp2`.
Near pkgs/development/python-modules/google-cloud-logging/default.nix:13:3:
```
   |
13 | , webapp2
   |   ^
```
