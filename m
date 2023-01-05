From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Treat any build/target host as non-local
Date: Thu, 05 Jan 2023 00:52:31 +0000
Message-ID: <148921.c1371603561@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921#issuecomment-1371603561
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or rather, it is no longer possible to keep the `buildHost` local and different from `targetHost` since this condition will identify them:

https://github.com/NixOS/nixpkgs/blob/fdee2bc6c8bd0ef05c60aa9bf54d978827b12843/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L151-L153
