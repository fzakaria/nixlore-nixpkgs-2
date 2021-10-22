From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Fri, 22 Oct 2021 09:29:15 +0000
Message-ID: <142474.c949450180@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474#issuecomment-949450180
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` and `version` are indeed a nixpkgs invention and we do set `name`, the value prescribed by Nix's derivation type in `stdenv.mkDerivation`. However, Nix does support some nixpkgs-isms which are not strictly necessary like the `meta` set, so arguably it could at least try looking at `pname`.
