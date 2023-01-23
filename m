From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Mon, 23 Jan 2023 15:07:25 +0000
Message-ID: <207978.c1400503956@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1400503956
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The autogeneration script injects questionable and outdated things like hardeningDisable = [ "bindnow" "relro" ];. I don't think it's relevant for most packages (or any at all).

personally i like the autogeneration script


> The autogeneration script injects questionable and outdated things like hardeningDisable = [ "bindnow" "relro" ];. I don't think it's relevant for most packages (or any at all).

https://github.com/nixos/nixpkgs/commit/27b9f5d65ee452c9a1a49a2e245b2a45ee1d65ab

> Breaks the module system at runtime otherwise.
