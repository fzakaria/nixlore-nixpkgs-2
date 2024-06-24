From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit remounts /nix/store rw
Date: Mon, 24 Jun 2024 19:04:37 +0000
Message-ID: <177946.c2187221932@nixpkgs.nixlore.dev>
In-Reply-To: <177946@nixpkgs.nixlore.dev>
References: <177946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177946#issuecomment-2187221932
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thesola10 Sure, but that's only a bandaid. `packagekit.service` shouldn't have a `rw` view of the store either.
