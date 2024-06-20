From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: driver/library version mismatch
Date: Thu, 20 Jun 2024 13:31:55 +0000
Message-ID: <138943.c2180707516@nixpkgs.nixlore.dev>
In-Reply-To: <138943@nixpkgs.nixlore.dev>
References: <138943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138943#issuecomment-2180707516
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LoganBarnett We should update the manual to re-iterate that referencing specific versions of `linuxPackages` (as opposed to `config.boot.kernelPackages`) and the driver (as opposed to `config.hardware.nvidia.package`) is almost always a red flag
