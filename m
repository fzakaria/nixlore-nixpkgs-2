From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: The Elder Scrolls IV: Oblivion crashes on startup
Date: Thu, 16 Mar 2023 23:06:40 +0000
Message-ID: <215831.c1472877700@nixpkgs.nixlore.dev>
In-Reply-To: <215831@nixpkgs.nixlore.dev>
References: <215831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215831#issuecomment-1472877700
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though, I'm wondering, is it normal for the game to crash when launching `Oblivion.exe` (instead of `OblivionLauncher.exe`)?
Like, it's the same with Wine downloaded from https://github.com/Kron4ek/Wine-Builds/releases/ (with `steam-run`).

However, for some reason, it launches fine from Bottles, even when using `winePackages.unstableFull` from the system. It's not even the FHS environment, it launches fine even with `bottles-unwrapped`...

EDIT: `winePackages.unstableFull`, not `winePackages.unstable`.
