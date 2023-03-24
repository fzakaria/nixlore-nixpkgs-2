From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Fri, 24 Mar 2023 10:41:53 +0000
Message-ID: <222229.rc1147405840@nixpkgs.nixlore.dev>
In-Reply-To: <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.patch.1910f7465bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1147405840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix

Oh and perhaps one more commit:

```
nixos/fontconfig: Change default subpixel to none

This is the upstream default since 2.14.2: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/030759b74f5b3ce7fab6d17bbda6377444e82841
```
