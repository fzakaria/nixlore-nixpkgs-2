From: "Meerschwein" <Meerschwein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luks initrd module segfaults with yubikey
Date: Thu, 10 Nov 2022 16:24:37 +0000
Message-ID: <200405.c1310552957@nixpkgs.nixlore.dev>
In-Reply-To: <200405@nixpkgs.nixlore.dev>
References: <200405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200405#issuecomment-1310552957
X-GitHub-Login: Meerschwein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem and found [this issue](https://github.com/sgillespie/nixos-yubikey-luks/issues/6) which mentioned disabling touch on the yubikey. That worked for me.
