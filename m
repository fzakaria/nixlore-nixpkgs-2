From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 04 Feb 2021 09:14:38 +0000
Message-ID: <105026.c773154941@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-773154941
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-fcommon`: I'd expect it's best to have this consistent with our gcc defaults: https://github.com/NixOS/nixpkgs/blob/a8b862efbc/pkgs/development/compilers/gcc/common/configure-flags.nix#L196
