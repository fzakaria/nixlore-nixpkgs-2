From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-toolbox: fails to start, appimage-exec.sh -w jetbrains-toolbox-extracted not such file or directory
Date: Mon, 22 May 2023 23:55:07 +0000
Message-ID: <233446.c1558205319@nixpkgs.nixlore.dev>
In-Reply-To: <233446@nixpkgs.nixlore.dev>
References: <233446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233446#issuecomment-1558205319
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is relegated to just jetbrains-toolbox. I've had identical issues with other AppImage apps like protonup-qt which I found when trying to wrap an AppImage myself.

For whatever reason something is attempting to execute appimage-exec.sh from the current directory instead of where the file actually is.
