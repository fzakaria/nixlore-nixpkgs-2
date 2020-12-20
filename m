From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-booloader" with systemd-boot is broken again
Date: Sun, 20 Dec 2020 13:31:10 +0000
Message-ID: <107255.c748608135@nixpkgs.nixlore.dev>
In-Reply-To: <107255@nixpkgs.nixlore.dev>
References: <107255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107255#issuecomment-748608135
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this comment recommends NOT to set `boot.loader.efi.canTouchEfiVariables = true`, because it can wear out the NVRAM: https://github.com/NixOS/nixos-hardware/pull/134#discussion_r361146814
