From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass2csv: init at 0.3.1
Date: Sat, 14 Aug 2021 02:18:22 +0000
Message-ID: <133824.c898797711@nixpkgs.nixlore.dev>
In-Reply-To: <133824@nixpkgs.nixlore.dev>
References: <133824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133824#issuecomment-898797711
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133824` at 12907bc6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pass2csv

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/applications/misc/pass2csv/default.nix:22:0:
```
   |
22 |     description = "Export pass(1), \"the standard unix password manager\", to CSV";
   | ^
```
--------

Result of `nixpkgs-review pr 133824` at af17c7a0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pass2csv
