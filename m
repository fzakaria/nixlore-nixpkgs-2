From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened profile may be setting unsuitable kernel parameters?
Date: Thu, 15 Dec 2022 12:18:40 +0000
Message-ID: <90704.c1352979550@nixpkgs.nixlore.dev>
In-Reply-To: <90704@nixpkgs.nixlore.dev>
References: <90704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90704#issuecomment-1352979550
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only kconfig should be improved, but hardened kernel should also switch to being built with latest clang and its options like CFI which is supported on both x86_64 and aarch64.

Another good tweak in hardened profile would be bind mounting everything as noexec except from `/nix/store` and directories like `/var/lib/flatpak/app` if such services are used
