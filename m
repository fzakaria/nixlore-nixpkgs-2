From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Sat, 22 Feb 2025 12:59:58 +0000
Message-ID: <244934.c2676189052@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2676189052
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people looking to just get it working. I was able to get both NVENC and QSV encoding work out of the box after installing the official flatpak + official QSV plugin (also a flatpak). And if you want declarative flatpaks try https://github.com/gmodena/nix-flatpak which worked great for me.
