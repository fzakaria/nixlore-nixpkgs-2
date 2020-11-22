From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: wezterm
Date: Sun, 22 Nov 2020 01:09:42 +0000
Message-ID: <90696.c731660973@nixpkgs.nixlore.dev>
In-Reply-To: <90696@nixpkgs.nixlore.dev>
References: <90696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90696#issuecomment-731660973
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of packaging wezterm and have succeeded to build and run it from a nix-shell environment. However, packaging it is proving difficult due to issues with the dependency vendoring that `rustPlatform.buildRustPackage` entails. I reproduced this using `cargo vendor` alone and created a ticket upstream so we can get this resolved: https://github.com/wez/wezterm/issues/337
