From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: make overrriding with separate debug info useful
Date: Thu, 16 Mar 2023 09:51:18 +0000
Message-ID: <219427.c1471630579@nixpkgs.nixlore.dev>
In-Reply-To: <219427@nixpkgs.nixlore.dev>
References: <219427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219427#issuecomment-1471630579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, it's not very cheap for the CDN (S3).  `qt5.qtbase.debug` is 301 MiB of du-size and compresses poorly to 292 MiB of .nar.xz (`-9` as I think that's what we use on cache.nixos.org).

EDIT: for comparison, the `.out` with the actual libs compresses to 9.2 MiB (!) and `.dev` to 3.3
