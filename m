From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python38Packages.meson
Date: Sun, 26 Feb 2023 05:47:54 +0000
Message-ID: <218108.c1445274449@nixpkgs.nixlore.dev>
In-Reply-To: <218108@nixpkgs.nixlore.dev>
References: <218108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218108#issuecomment-1445274449
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/214941

- `katawa-shoujo` -> `unrpa` (extracting icon for desktop file) -> `uncompyle6` requires python38:
  https://github.com/rocky/python-uncompyle6/issues/331
-  `uncompyle6` -> `hypothesis` -> `sphinx-codeautolink` -> `matplotlib` -> `fonttools` -> `scipy` -> `meson-python` -> `meson` requires a matching Meson

Edit: This seems to be a recent breakage, as it built fine on the version of Nixpkgs that PR was based on.
