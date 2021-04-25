From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs package fails to generate a module and provide zfs filesystem support
Date: Sun, 25 Apr 2021 13:22:17 +0000
Message-ID: <120585.c826323867@nixpkgs.nixlore.dev>
In-Reply-To: <120585@nixpkgs.nixlore.dev>
References: <120585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120585#issuecomment-826323867
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "add 'zfs' to configuration.nix" - do you mean in environment.systemPackages? If so, this is WAI. You'd need to add zfs to boot.supportedFilesystems (or add "zfs" to boot.kernelModules and boot.extraModulePackages) to get the kernel module.
