From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make versionned llvm packages discoverable
Date: Fri, 26 Mar 2021 20:28:24 +0000
Message-ID: <115288.c808490935@nixpkgs.nixlore.dev>
In-Reply-To: <115288@nixpkgs.nixlore.dev>
References: <115288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115288#issuecomment-808490935
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost did that: all *newly introduced* clang${n}Stdenv aliases were moved to aliases.nix. I haven't touched `clangStdenv` because it is used in the static adapter, and I don't understand enough of it to dare change it.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/static.nix#L93
