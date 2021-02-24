From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.12.2 -> 4.13.0
Date: Wed, 24 Feb 2021 23:27:01 +0000
Message-ID: <114295.c785461390@nixpkgs.nixlore.dev>
In-Reply-To: <114295@nixpkgs.nixlore.dev>
References: <114295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114295#issuecomment-785461390
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114295` at 0b670b4b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- slack <https://gist.github.com/1efdfd5eabc40acb609ceb9f7268f7ca>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/instant-messengers/slack/default.nix:134:5:
```
    |
134 |     installPhase = ''
    |     ^
```
