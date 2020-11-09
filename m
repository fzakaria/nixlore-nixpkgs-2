From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Mon, 09 Nov 2020 15:54:23 +0000
Message-ID: <102632.c724101206@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-724101206
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 From what I understand, the changes from Nix master trickle down into the `nixUnstable` [package](https://github.com/NixOS/nixpkgs/commits/nixos-unstable/pkgs/tools/package-management/nix/default.nix) like any other upstream package would. As such, it seems hard to give any useful estimate.

Currently, a [PR](https://github.com/NixOS/nixpkgs/pull/102932) for upgrading `nixUnstable` seems to be blocked by incompatibilities with Hydra, so it might take a while.
