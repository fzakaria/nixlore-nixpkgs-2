From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tour: build fails to find generated resources
Date: Sun, 28 Feb 2021 14:12:12 +0000
Message-ID: <114659.c787458824@nixpkgs.nixlore.dev>
In-Reply-To: <114659@nixpkgs.nixlore.dev>
References: <114659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114659#issuecomment-787458824
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gonna try to just switch it to `cargoSetupHook`. We should probably update gnome docs for Rust+Gnome packages

Yeah, I think that would be best. The idea of the hooks is that `buildRustPackage` is not necessary anymore in mixed projects. I will also do a PR for cargoBuildHook, since it should not be used when `buildPhase` is set explicitly.
