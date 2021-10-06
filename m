From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] rustPlatform.buildRustPackage: do not add libiconv to buildInputs
Date: Wed, 06 Oct 2021 08:19:00 +0000
Message-ID: <122231.c935725640@nixpkgs.nixlore.dev>
In-Reply-To: <122231@nixpkgs.nixlore.dev>
References: <122231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122231#issuecomment-935725640
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to be there in 21.05?
> 
> [](https://github.com/NixOS/nixpkgs/blob/6613a30c5e3ee59753181512b4bedd4121569925/pkgs/build-support/rust/default.nix#L122)

lorri still breaks as far as I can see: https://github.com/nix-community/lorri/pull/71/checks?check_run_id=3812404819
