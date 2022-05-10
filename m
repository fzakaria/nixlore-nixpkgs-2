From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission-gtk: fixup build on darwin
Date: Tue, 10 May 2022 06:20:03 +0000
Message-ID: <172138.c1121975451@nixpkgs.nixlore.dev>
In-Reply-To: <172138@nixpkgs.nixlore.dev>
References: <172138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172138#issuecomment-1121975451
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested torrents on NixOS even without icons, though UX is certainly worse.

I'd expect the installation would be like:
- ensure `$HOME/.nix-profile/share` in `$XDG_DATA_DIRS`
- `nix-env -iA nixpkgs.tango-icon-theme` (or some other one)
- maybe you need to select the theme in some gtk settings?  (I've been using `xfce4-appearance-settings` for this on NixOS)
