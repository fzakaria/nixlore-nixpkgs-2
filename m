From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Tue, 07 Sep 2021 13:11:05 +0000
Message-ID: <136751.c914294026@nixpkgs.nixlore.dev>
In-Reply-To: <136751@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#issuecomment-914294026
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- taoup

`taoup --help` should also look neater now:
```
(nix-shell) [zakame:~/.cache/nixpkgs-review/rev-2132d813cb0845647ee3cb19906cf8c63ee1e88e] $ taoup --help
usage: taoup [arguments]
       taoup                    Display all fortunes and sections.
       taoup < --help | -h >    This help.
       taoup --whitetrash       Convert ANSI colors for light/white terminals.
       taoup --machine          Remove ANSI colors.
       taoup --fortune          Convert output to fortune format (and lose colors).
```
