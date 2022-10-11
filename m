From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update python poetry from 1.1.4 to 1.2.0
Date: Tue, 11 Oct 2022 21:22:56 +0000
Message-ID: <190185.c1275289821@nixpkgs.nixlore.dev>
In-Reply-To: <190185@nixpkgs.nixlore.dev>
References: <190185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190185#issuecomment-1275289821
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you did anything wrong. It's a bit confusing, from what I can tell there's a top-level `poetry` that is tied to `poetry2nix`, then there's a separate Python package for Poetry, such as `python310Packages.poetry`, which had already been updated to 1.2.0.

Assuming that doesn't change then yeah reporting to `poetry2nix` would probably be a more direct way of getting it done. But updates were needed in `nixpkgs` anyways, so IMO this issue was fine.
