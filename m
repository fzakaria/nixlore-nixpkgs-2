From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-signal: Fix incorrect escaping in wrapper
Date: Mon, 03 May 2021 06:14:34 +0000
Message-ID: <121564.c831045624@nixpkgs.nixlore.dev>
In-Reply-To: <121564@nixpkgs.nixlore.dev>
References: <121564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121564#issuecomment-831045624
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121564` at 9fb7b6dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mautrix-signal

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-signal/default.nix:50:0:
```
   |
50 |     description = "A Matrix-Signal puppeting bridge";
   | ^
```
--------

Result of `nixpkgs-review pr 121564` at 9fb7b6dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mautrix-signal

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-signal/default.nix:50:0:
```
   |
50 |     description = "A Matrix-Signal puppeting bridge";
   | ^
```
