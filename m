From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit remounts /nix/store rw
Date: Fri, 17 Jun 2022 19:41:17 +0000
Message-ID: <177946.c1159178427@nixpkgs.nixlore.dev>
In-Reply-To: <177946@nixpkgs.nixlore.dev>
References: <177946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177946#issuecomment-1159178427
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Totally unverified hypothesis: when running nix-shell as root, the store is remounted read only, because by default nix run as root does not go through the daemon. An explanation could be that this backend uses the same code path.
