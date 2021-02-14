From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: 2.2.2 -> 2.2.3
Date: Sun, 14 Feb 2021 06:15:25 +0000
Message-ID: <113084.c778733799@nixpkgs.nixlore.dev>
In-Reply-To: <113084@nixpkgs.nixlore.dev>
References: <113084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113084#issuecomment-778733799
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113084` at aad5cf59 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pcb2gcode <https://gist.github.com/86a7c3c48c6a26e3128a490bdd6a152b>

  1 suggestion:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/tools/misc/pcb2gcode/default.nix:11:3:
```
   |
11 | , bash
   |   ^
```
