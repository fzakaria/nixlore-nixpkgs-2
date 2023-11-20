From: "hydragyrum32" <hydragyrum32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Mon, 20 Nov 2023 04:20:27 +0000
Message-ID: <189851.c1818203941@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1818203941
X-GitHub-Login: hydragyrum32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same symptoms on sway, nixos 23.05 and unstable, the environment fix to PATH causes `systemd-run --user --pipe gio open https://github.com` to fail silently (appears to succeed, but no browser tab or window is opened, gio open without being wrapped in systemd-run works fine
