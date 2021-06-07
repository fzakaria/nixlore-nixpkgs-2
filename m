From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/self-deploy: make nixAttribute nullable
Date: Mon, 07 Jun 2021 19:44:12 +0000
Message-ID: <125617.c856207012@nixpkgs.nixlore.dev>
In-Reply-To: <125617@nixpkgs.nixlore.dev>
References: <125617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125617#issuecomment-856207012
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use of `lib.cli.toGNUCommandLineShell` means this "just works", essentially. If `nixAttribute` is null, then there's no `--attr` passed to the nix-build command.
