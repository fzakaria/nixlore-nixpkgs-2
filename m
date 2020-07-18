From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio USB adapter does not work with pulseaudio
Date: Sat, 18 Jul 2020 04:13:11 +0000
Message-ID: <93335.c660421506@nixpkgs.nixlore.dev>
In-Reply-To: <93335@nixpkgs.nixlore.dev>
References: <93335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93335#issuecomment-660421506
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any issues with USB sound devices.

![Screenshot from 2020-07-18 06-01-55](https://user-images.githubusercontent.com/91113/87844316-5abd8c80-c8bc-11ea-9550-425490342955.png)

Tested with:

- plugable USB Audio Adapter
- Sharkoon Gaming DAC Pro S

Pulseaudio is enabled by Pantheon desktop using `hardware.pulseaudio.enable = mkDefault true;`. Maybe test with the default package?

---

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.41, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"home-manager-20.03, nixos-20.03.1950.48723f48ab9, nixos-hardware, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
