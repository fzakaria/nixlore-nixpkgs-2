From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidenv: use emulator from the path that makes it find qemu
Date: Sun, 04 Dec 2022 19:02:13 +0000
Message-ID: <202088.c1336492184@nixpkgs.nixlore.dev>
In-Reply-To: <202088@nixpkgs.nixlore.dev>
References: <202088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202088#issuecomment-1336492184
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Done :) The emulator uses qemu from its own executable directory with this patch, so AFAIU there's no impurity after that. (I seem to understand that it's using a patched qemu and can't use the system qemu; not sure but it's already building the qemu today anyway)

@primeos Ooh sorry about that! I hadn't thought of checking the date :sweat_smile:
