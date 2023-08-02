From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwuzla: unstable-2022-10-03 -> 0.1.0
Date: Wed, 02 Aug 2023 20:32:17 +0000
Message-ID: <246779.c1662929270@nixpkgs.nixlore.dev>
In-Reply-To: <246779@nixpkgs.nixlore.dev>
References: <246779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246779#issuecomment-1662929270
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ofborg this regresses the build on darwin (which used to work, https://hydra.nixos.org/build/229689334) maybe it needs to be compiled with gccStdenv or a more recent compiler version?
