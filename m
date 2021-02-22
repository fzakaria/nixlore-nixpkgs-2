From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fuzzyfinder: init at 2.1.0, caerbannog: init at 0.3
Date: Mon, 22 Feb 2021 23:24:55 +0000
Message-ID: <114039.c783750879@nixpkgs.nixlore.dev>
In-Reply-To: <114039@nixpkgs.nixlore.dev>
References: <114039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114039#issuecomment-783750879
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114039` at b80207d6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- caerbannog <https://gist.github.com/99f97ede0664a205c47b89ead7f3e8d4>
- python37Packages.fuzzyfinder <https://gist.github.com/312b2f9ba6c08e7607e0aefe37c93e4c>
- python38Packages.fuzzyfinder <https://gist.github.com/a02e9f836c956024e23f7c7eb2feaee0>
- python39Packages.fuzzyfinder <https://gist.github.com/470319f795ec427902f904d1de83bdd4>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/misc/caerbannog/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 114039` at b80207d6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- caerbannog <https://gist.github.com/8024726ffda5c79d3389187c5874d600>
- python37Packages.fuzzyfinder <https://gist.github.com/03e4e721bcc4fc91ccddd3d843339d6f>
- python38Packages.fuzzyfinder <https://gist.github.com/d551e4d71d7a1444ffd4ffc3935b3ccf>
- python39Packages.fuzzyfinder <https://gist.github.com/b1547fc1a7277587a95d66ea47f01e0e>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/misc/caerbannog/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
