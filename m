From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Sat, 05 Dec 2020 13:49:24 +0000
Message-ID: <95226.c739253495@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-739253495
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [x] niv stuff has been eliminated (no longer using `nix/sources.nix`)
* [x] removed nixGL, crate2nix, etc.
* [ ] need to figure out what to do with `nix/Cargo.nix` since it refers to repo-local crates. I can import it from the repo but I don't think that's clean nor accepted.
