From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Mon, 26 Jul 2021 19:40:11 +0000
Message-ID: <126141.c886974479@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886974479
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark: @regnat verified only against 21.05, but it does fix the issue; Nix finishes the system build.

 - Tested with: 09ffd851c3671fec991e0ff6c761da5d8ccf6e04 (and Nix back at 2.3.14)

(I do not know if the issue exists on unstable.)
