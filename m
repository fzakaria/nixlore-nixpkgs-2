From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AX200 Bluetooth doesn't work on NixOS
Date: Mon, 12 Apr 2021 15:01:08 +0000
Message-ID: <93452.c817885155@nixpkgs.nixlore.dev>
In-Reply-To: <93452@nixpkgs.nixlore.dev>
References: <93452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93452#issuecomment-817885155
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an Intel AX201 network card on my new laptop. The bluetooth device is unable to be detected when booting from the NixOS 20.09 Plasma5 Desktop live image built against recent releases-20.09 (a7ff7a57c96).
Result of `nix-info -m` in the live session:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3418.89a06218ca0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3418.89a06218ca0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

**Update**
I have just found out that bluetooth service is not even enabled in the live images.
Bluetooth works on my machine.
