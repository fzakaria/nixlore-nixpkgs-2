From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: A volatile `/` (i.e. on a tmpfs) does not work with the systemd initrd and 9p mounts
Date: Fri, 07 Jul 2023 11:21:45 +0000
Message-ID: <240175.c1625264976@nixpkgs.nixlore.dev>
In-Reply-To: <240175@nixpkgs.nixlore.dev>
References: <240175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240175#issuecomment-1625264976
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should consider using `systemd.volatile=

As far as I can tell we could only do this if we mounted `/nix/store` under `/usr`.
