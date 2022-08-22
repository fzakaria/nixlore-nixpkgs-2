From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-dns: 3.1.9 -> 3.2.0
Date: Mon, 22 Aug 2022 09:39:43 +0000
Message-ID: <187832.c1222107394@nixpkgs.nixlore.dev>
In-Reply-To: <187832@nixpkgs.nixlore.dev>
References: <187832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187832#issuecomment-1222107394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, unit tests are broken on 32-bit.  We might wait for a bit while upstream looks into that, though it's probably uncommon use case combination, nixpkgs + 32-bit DNS server.
