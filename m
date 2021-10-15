From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Fri, 15 Oct 2021 06:01:19 +0000
Message-ID: <141596.c944024775@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-944024775
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `qemu-common` is not pulled in as a top level derivation, it is imported in other places.

I think I need to override` vmTools.qemu-common`.
