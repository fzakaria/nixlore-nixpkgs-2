From: "SitAAAx" <SitAAAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] adds protoc-gen-[prost, prost-crate, prost-serde, tonic]
Date: Fri, 14 Jul 2023 17:52:09 +0000
Message-ID: <203836.c1636191442@nixpkgs.nixlore.dev>
In-Reply-To: <203836@nixpkgs.nixlore.dev>
References: <203836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203836#issuecomment-1636191442
X-GitHub-Login: SitAAAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restructured commits hopefully as requested.
Removed `cargoBuildFlags` and `nativeBuildInputs` because they do not seem to have an effect on the output.
Used back then https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/protoc-gen-rust/default.nix as template.
But I am still new to nix packaging and can not say if I am doing something wrong.
Please bear with me.
