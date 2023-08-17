From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Added security to hardened.nix profile
Date: Thu, 17 Aug 2023 23:41:00 +0000
Message-ID: <248060.c1683118272@nixpkgs.nixlore.dev>
In-Reply-To: <248060@nixpkgs.nixlore.dev>
References: <248060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248060#issuecomment-1683118272
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the change, CI should pass now.

Please squash the commits and follow this section: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

In particular a commit per logical unit and the message following the template:

`(pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)`

Example with 2 commits:

Commit A
```
nixos/profiles/hardened: additional security meassures

- coredump: [details]
- execWheelOnly: [details
```
Commit B
```
nixos/profiles/hardened: remove scudo as default memory allocator

[details]
```
