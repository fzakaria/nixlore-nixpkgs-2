From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.semver: init at 0.1.0
Date: Mon, 17 Oct 2022 07:32:38 +0000
Message-ID: <196364.c1280415878@nixpkgs.nixlore.dev>
In-Reply-To: <196364@nixpkgs.nixlore.dev>
References: <196364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196364#issuecomment-1280415878
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for submitting the package! Two things that I notice: 
1. There is [specific build support for OCaml packages](https://nixos.org/manual/nixpkgs/stable/#sec-language-ocaml-packaging) that would clean up this derivation a bit. The manual only lists `buildDunePackage` however there is also a `buildOasisPackage` with the same call semantic
2. There is `fetchFromGitHub` (which you can also see in use in the linked manual page) that would be a bit cleaner than fetching the tarball
