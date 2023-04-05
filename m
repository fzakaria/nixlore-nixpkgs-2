From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi-networkscan no longer builds
Date: Wed, 05 Apr 2023 23:32:02 +0000
Message-ID: <200060.c1498282813@nixpkgs.nixlore.dev>
In-Reply-To: <200060@nixpkgs.nixlore.dev>
References: <200060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200060#issuecomment-1498282813
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any Nixpkgs policy regarding third-party mirrors in cases like this? I'm not sure if we should rely on it,

In this case we should be able to verify that the file is the same one as before because it's the same version and we have the hash. The file won't ever be updated so no need to worry about that

> use some other mechanism 

Normally we'd use the internet archive if it's available there , but it's slow

(Archived it https://web.archive.org/web/20230405232854/https://buzo.eu/mirror/epson/imagescan-bundle-fedora-32-3.65.0.x64.rpm.tar.gz)


> (maybe even remove the package, since it's no longer supported).

I think it's good to keep it if there's no replacement or the replacement doesn't support older hardware
