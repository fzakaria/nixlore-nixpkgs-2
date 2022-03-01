From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Tue, 01 Mar 2022 18:46:26 +0000
Message-ID: <147503.c1055747154@nixpkgs.nixlore.dev>
In-Reply-To: <147503@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#issuecomment-1055747154
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand what could be wrong on aarch64-darwin, the logs between aarch64 & x86_64 look pretty much the same but only one of them links fine. On aarch64 it isn't using `fixDarwinDylibNames`, but adding that didn't seem to fix anything.

Maybe someone from @NixOS/darwin-maintainers could help me out here? I don't have access to aarch64-darwin hardware to debug this myself.
