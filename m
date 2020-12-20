From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-booloader" with systemd-boot is broken again
Date: Sun, 20 Dec 2020 13:34:32 +0000
Message-ID: <107255.c748608512@nixpkgs.nixlore.dev>
In-Reply-To: <107255@nixpkgs.nixlore.dev>
References: <107255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107255#issuecomment-748608512
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Ah, the default value of boot.loader.efi.canTouchEfiVariables is false, [...]

Well, except that `nixos-generate-config` sets it to true, so it _is_ enabled by default for NixOS EFI installs.
