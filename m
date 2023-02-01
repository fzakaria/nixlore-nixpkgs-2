From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: can't take screenshots in fullscreen games
Date: Wed, 01 Feb 2023 15:27:57 +0000
Message-ID: <100435.c1412250347@nixpkgs.nixlore.dev>
In-Reply-To: <100435@nixpkgs.nixlore.dev>
References: <100435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100435#issuecomment-1412250347
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it again with the same game _GemCraft - Chasing Shadows_ (from Steam via Proton) and get this pattern now.

![Screenshot from 2023-02-01 16-16-43](https://user-images.githubusercontent.com/91113/216083622-e0f610ef-6470-4eae-bf89-84da4557bfd1.png)

I see the same pattern when Google Chrome hangs and the content is not rendered:

![Screenshot from 2021-10-01 17-47-57](https://user-images.githubusercontent.com/91113/216085658-b5c6b8eb-df9a-4eeb-8cb3-3410eabdbd6e.png)

It would be interesting to know where this pattern comes from. It's probably not intentional.

Screenshots of Fullscreen YouTube do still work.

---

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 22.11 (Raccoon), 22.11.1777.cdead16a444`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
