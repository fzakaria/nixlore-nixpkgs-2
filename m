From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Mon, 29 Jun 2020 11:59:32 +0000
Message-ID: <91746.c651070013@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-651070013
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this is currently based on staging commit where firefox fails to build with
> /nix/store/c9lv38avybpz0laav8dy3455bpnamqqk-stdenv-linux/setup: line 100: /nix/store/r322iwc2b61r53rgdxw8l9d4hgwhzcbi-gcc-wrapper-9.3.0/nix-support/libcxx-cxxflags: No such file or directory

EDIT: cross-ref: https://github.com/NixOS/nixpkgs/pull/85189#commitcomment-40248971  (solved)
