From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: init at 0.5.2
Date: Sat, 23 Sep 2023 02:57:49 +0000
Message-ID: <252989.c1732191356@nixpkgs.nixlore.dev>
In-Reply-To: <252989@nixpkgs.nixlore.dev>
References: <252989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252989#issuecomment-1732191356
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, migrate it to https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md

Simply rename to `pkgs/applications/audio/supersonic/default.nix` to `pkgs/by-name/su/supersonic/package.nix`, and remove `supersonic` from `all-packages.nix` (keep `supersonic-wayland`)
