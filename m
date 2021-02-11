From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage() requires change of cargoDeps checksum when version changes
Date: Thu, 11 Feb 2021 13:04:56 +0000
Message-ID: <112763.c777441513@nixpkgs.nixlore.dev>
In-Reply-To: <112763@nixpkgs.nixlore.dev>
References: <112763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112763#issuecomment-777441513
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * Benefit: you cannot accidentally forget to update `cargoSha256`, since the output changes with the version bump.

Do we not also catch this with https://github.com/NixOS/nixpkgs/blob/65aeed59c52c572eccdf9237ce45d9fb0fd18b91/pkgs/build-support/rust/default.nix#L172 ?
