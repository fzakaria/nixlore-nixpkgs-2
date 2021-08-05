From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pyunbound: 1.9.3 -> 1.13.1 and fix build
Date: Thu, 05 Aug 2021 22:08:25 +0000
Message-ID: <132811.c893839140@nixpkgs.nixlore.dev>
In-Reply-To: <132811@nixpkgs.nixlore.dev>
References: <132811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132811#issuecomment-893839140
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux the `patchElf` call is needed, because `_unbound.la` is by default referecnes `libunbound.so.8` under the build directory as shown by `ldd` Is this not the case on darwin?
