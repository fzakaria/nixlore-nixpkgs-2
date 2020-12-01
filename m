From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cross-compile configuration for reMarkable 2 tablet
Date: Tue, 01 Dec 2020 19:09:19 +0000
Message-ID: <105432.c736758365@nixpkgs.nixlore.dev>
In-Reply-To: <105432@nixpkgs.nixlore.dev>
References: <105432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105432#issuecomment-736758365
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you able to install it nix-env -i and use it? Try lauching nix-shell on the device and so on. — @siraben

Yes, I ran `nix-env -u /nix/store/<hash>-nix-2.3.9-armv7l-unknown-linux-gnueabihf` and it replaced the prebuilt nix installation in my user profile. It continues to work fine.
