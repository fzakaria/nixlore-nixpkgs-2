From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: bump default 5.10 -> 5.15
Date: Thu, 03 Feb 2022 08:08:29 +0000
Message-ID: <152505.c1028705958@nixpkgs.nixlore.dev>
In-Reply-To: <152505@nixpkgs.nixlore.dev>
References: <152505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1028705958
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.linux_5_15` still won't build, too.  As our big channels contain i686 ISO, I believe we'd need to do something about that, though I guess it could be keeping 5.10 as the default for i686.
