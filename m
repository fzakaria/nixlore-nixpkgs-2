From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: add shell completions
Date: Mon, 04 Sep 2023 14:22:09 +0000
Message-ID: <252783.c1705355262@nixpkgs.nixlore.dev>
In-Reply-To: <252783@nixpkgs.nixlore.dev>
References: <252783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252783#issuecomment-1705355262
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why `nixpkgs-review pr` thinks it has to build all that `linux*` stuff?

Timetrap is a dependency of [prl-tools](https://github.com/nixos/nixpkgs/blob/master/pkgs/os-specific/linux/prl-tools/default.nix#L33) which is inside the linux directory. Not sure why are there so many rebuilds though
