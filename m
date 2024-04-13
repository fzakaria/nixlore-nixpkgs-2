From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: runtime crash on aarch64-darwin
Date: Sat, 13 Apr 2024 15:44:22 +0000
Message-ID: <247162.c2053683592@nixpkgs.nixlore.dev>
In-Reply-To: <247162@nixpkgs.nixlore.dev>
References: <247162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247162#issuecomment-2053683592
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://github.com/espanso/espanso/issues/1945

Does anyone know why this compiles and runs fine with the host toolchain on aarch64-darwin but crashes (at runtime) when compiled with nix?

Some kind of different compile flags I'm sure.
