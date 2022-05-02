From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Mon, 02 May 2022 00:21:42 +0000
Message-ID: <167025.c1114379028@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1114379028
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #73404 is blocking installation if `config.boot.initrd.secrets` is set.

Not sure if it is related, but I also have initrd secrets set, and on latest `nixos-unstable` I have a strange "not a git repo" error if I call `sudo nixos-rebuild`, but if I instead pass the `--use-remote-sudo` flag it rebuilds just fine :shrug:
