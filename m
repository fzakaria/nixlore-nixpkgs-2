From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd Stage 1 includes unnecessary fsPackages
Date: Wed, 16 Nov 2022 17:20:35 +0000
Message-ID: <201519.c1317380058@nixpkgs.nixlore.dev>
In-Reply-To: <201519@nixpkgs.nixlore.dev>
References: <201519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201519#issuecomment-1317380058
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which is obviously not necessary for almost anyone.

Is that accurate? I remember my system failing to run fsck.fat on boot a few times because it's trying to check /boot. FAT32 /boot is very common for UEFI systems.
