From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XKB extraLayouts: Makefile.am: No such file or directory
Date: Sun, 16 Jul 2023 20:27:48 +0000
Message-ID: <243837.c1637183193@nixpkgs.nixlore.dev>
In-Reply-To: <243837@nixpkgs.nixlore.dev>
References: <243837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243837#issuecomment-1637183193
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use e74e68449c385db82de3170288a28cd0f608544f . that does not have those changes. For a list you can look at https://hydra.nixos.org/jobset/nixos/trunk-combined in the "Input changes" column. That is a log of the "nixos-unstable" branch, for which the binary cache has been filled after a few tests have been run.
