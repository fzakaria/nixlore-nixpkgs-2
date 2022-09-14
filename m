From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Wed, 14 Sep 2022 23:37:14 +0000
Message-ID: <190373.c1247404279@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#issuecomment-1247404279
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things done:

* Added `passthru.tests.version`.
* Added `meta.mainProgram`.
* Removed the `nix-shell` shebang from `passthru.updateScript`, instead we now provide the dependencies from the derivation.
* Applied https://github.com/NixOS/nixpkgs/pull/180567/commits/9c3dc20a5d65e3716b4b1ae9c49a0ba1244e5376 from @SuperSamus for some general cleanup, mainly removing unused dependencies.
