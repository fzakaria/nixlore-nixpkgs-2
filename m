From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.3->0.5.4 to support nix 2.9.0
Date: Tue, 31 May 2022 08:00:12 +0000
Message-ID: <175567.c1141794626@nixpkgs.nixlore.dev>
In-Reply-To: <175567@nixpkgs.nixlore.dev>
References: <175567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175567#issuecomment-1141794626
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know why ofborg doesn't like this in my package file? It builds on my machine.

`  cargoLock.lockFile = "${src}/Cargo.lock";`

Fail log: https://gist.github.com/GrahamcOfBorg/6fb8a3bb2f56968b5610967bcf57e647

I did just change it to `cargoSha256` but I was hoping I could avoid having to deal with two hashes.
