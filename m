From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Sun, 28 Feb 2021 19:35:57 +0000
Message-ID: <114670.c787509152@nixpkgs.nixlore.dev>
In-Reply-To: <114670@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#issuecomment-787509152
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114670` at 312aec13 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pleroma-bot <https://gist.github.com/10a9876836710b6cb7cf1b251f27ba57>

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pleroma-bot/default.nix:24:3:
```
   |
24 |   checkPhase = "pytest";
   |   ^
```
