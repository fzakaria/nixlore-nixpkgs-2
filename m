From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-booloader" with systemd-boot is broken again
Date: Sun, 20 Dec 2020 14:42:01 +0000
Message-ID: <107255.c748616643@nixpkgs.nixlore.dev>
In-Reply-To: <107255@nixpkgs.nixlore.dev>
References: <107255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107255#issuecomment-748616643
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, the [nixos systemd-boot test](https://github.com/NixOS/nixpkgs/blob/b278a7d75ae96d1416791da99b778eb46018a9b2/nixos/tests/systemd-boot.nix#L12) uses `virtualisation.useEFIBoot = true`. That results in success!
