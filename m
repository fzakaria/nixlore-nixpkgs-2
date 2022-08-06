From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.12.2 -> 8.13.0
Date: Sat, 06 Aug 2022 12:04:44 +0000
Message-ID: <184122.c1207202814@nixpkgs.nixlore.dev>
In-Reply-To: <184122@nixpkgs.nixlore.dev>
References: <184122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184122#issuecomment-1207202814
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyvips needs to be upgraded to v2.2.1 to support libvips 8.13:

> ## Version 2.2.1 (released 12 JUn 2022)
>
> add seek and end handlers for TargetCustom [jcupitt]
> add block_untrusted_set, operation_block_set [jcupitt]
> update for libvips 8.13 [jcupitt]

https://github.com/libvips/pyvips/blob/master/CHANGELOG.rst
