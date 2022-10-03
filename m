From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Mon, 03 Oct 2022 19:35:05 +0000
Message-ID: <187960.c1265938000@nixpkgs.nixlore.dev>
In-Reply-To: <187960@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#issuecomment-1265938000
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the missing `gogdl` dependencies to the FHS, but I have no idea why `nixpkgs-review` fails to evaluate the derivation, because I can verify that `kdialog` is a derivation at the top level with,
```console
❯ nix repl .
Welcome to Nix 2.8.1. Type :? for help.

Loading '.'...
Added 17064 variables.

nix-repl> :p kdialog
«derivation /nix/store/sr9i07jqdhs3k5pmykmh04q91mb38bbv-kdialog-22.08.1.drv»
```
And the `heroic` derivation builds successfully.
