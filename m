From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit remounts /nix/store rw
Date: Sat, 22 Jun 2024 16:33:36 +0000
Message-ID: <177946.c2184091269@nixpkgs.nixlore.dev>
In-Reply-To: <177946@nixpkgs.nixlore.dev>
References: <177946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177946#issuecomment-2184091269
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we just unshare the entire `packagekit.service` unit instead using `PrivateMounts=yes`? I don't see a situation where PackageKit would need to modify the global mount namespace.
