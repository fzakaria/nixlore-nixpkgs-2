From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installation-cd: add more guest tools to NixOS graphical installation base
Date: Mon, 16 May 2022 09:41:04 +0000
Message-ID: <172668.c1127452998@nixpkgs.nixlore.dev>
In-Reply-To: <172668@nixpkgs.nixlore.dev>
References: <172668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172668#issuecomment-1127452998
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix#L161

The package is indeed broken on the latest kernel.
I see two options:
1. Simply remove the VBox guest addition from the ISO and tell people to use VMware Player / Qemu.
2. Optionally include it if it is not marked broken in the current build. This makes it hard to guarantee it will work in VBox however.
