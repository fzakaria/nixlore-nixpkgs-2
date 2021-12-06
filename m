From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Mon, 06 Dec 2021 22:35:34 +0000
Message-ID: <148947.c987310616@nixpkgs.nixlore.dev>
In-Reply-To: <148947@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#issuecomment-987310616
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be better as a hook
https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks

Some examples 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/install-shell-files/default.nix

https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/setup-hooks

https://github.com/NixOS/nixpkgs/search?q=makeSetupHook&type=
