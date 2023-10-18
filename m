From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 18 Oct 2023 21:24:39 +0000
Message-ID: <257733.c1769344166@nixpkgs.nixlore.dev>
In-Reply-To: <257733@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#issuecomment-1769344166
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having some trouble running the test.

```console
[nix-shell:~/.cache/nixpkgs-review/pr-257733/nixpkgs]$ nix-build -A nixosTests.tachidesk-server
error: attribute 'dataDir' missing

       at /home/h7x4/.cache/nixpkgs-review/pr-257733/nixpkgs/nixos/modules/services/web-apps/tachidesk-server.nix:97:21:

           96|           type = types.path;
           97|           default = cfg.config.dataDir;
             |                     ^
           98|           defaultText = lib.literalExpression "config.dataDir";
(use '--show-trace' to show detailed location information)

```
