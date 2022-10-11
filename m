From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binwalk doesn't build on macOS because of permissions
Date: Tue, 11 Oct 2022 09:12:15 +0000
Message-ID: <168231.c1274371210@nixpkgs.nixlore.dev>
In-Reply-To: <168231@nixpkgs.nixlore.dev>
References: <168231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168231#issuecomment-1274371210
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed on [Hydra](https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/python39Packages.binwalk.aarch64-darwin) and tested with `nix build nixpkgs#python39Packages.binwalk --rebuild`.
