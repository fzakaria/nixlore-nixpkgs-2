From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwifi error causing `systemd-journald` to log heavily on NixOS
Date: Sat, 11 Jul 2020 08:23:38 +0000
Message-ID: <92737.c657014518@nixpkgs.nixlore.dev>
In-Reply-To: <92737@nixpkgs.nixlore.dev>
References: <92737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92737#issuecomment-657014518
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just found a solution (or workaround):

Specify the Linux kernel to use with
`boot.kernelPackages = pkgs.linuxPackages_4_19`
in `/etc/nixos/configuration.nix`

I don't know if there would be any potential side effect, but it works for me.
