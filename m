From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Mon, 24 May 2021 06:32:11 +0000
Message-ID: <124042.c846790111@nixpkgs.nixlore.dev>
In-Reply-To: <124042@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#issuecomment-846790111
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have now added support for patching otf as well, and I've split the derivation in two: nerdfonts-patcher-unwrapped for the patcher itself, and nerdfonts-patcher which is a sort of wrapper derivation for patching fonts. While trying to build the nerdfonts-patcher derivation I get an issue I don't know how to resolve:
> 
> ```
> unpacking sources
> variable $src or $srcs should point to the source
> ```

mkDerivation need a src or srcs to be set. I proposed to switch to runCommand, here you do not need to set src.
