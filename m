From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add flashrom to fwupd in order to support StarBook Mk V
Date: Wed, 25 Jan 2023 23:53:08 +0000
Message-ID: <153238.c1404371647@nixpkgs.nixlore.dev>
In-Reply-To: <153238@nixpkgs.nixlore.dev>
References: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238#issuecomment-1404371647
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@R-VdP  `flashrom` is missing a pkg-config file. That file will be generated when we switch flashrom to Meson build system (add `meson` and `ninja` to `nativeBuildInputs`). It will be necessary to look into the source what is the replacement for `CONFIG_JLINK_SPI` https://cs.github.com/flashrom/flashrom?q=CONFIG_JLINK_SPI.
