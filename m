From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkbashisms: Remove. Available in debian-devscripts
Date: Mon, 26 Oct 2020 21:46:02 +0000
Message-ID: <93665.rc512288612@nixpkgs.nixlore.dev>
In-Reply-To: <93665.patch.4220b919eb49@nixpkgs.nixlore.dev>
References: <93665@nixpkgs.nixlore.dev> <93665.patch.4220b919eb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93665#discussion_r512288612
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -69,7 +69,6 @@ mapAliases ({
>    casperjs = throw "casperjs has been removed, it was abandoned by upstream and broken.";
>    catfish = xfce.catfish; # added 2019-12-22
>    cgmanager = throw "cgmanager was deprecated by lxc and therefore removed from nixpkgs."; # added 2020-06-05
> -  checkbashism = checkbashisms; # added 2016-08-16

Maybe put a note here that the standalone package has been removed.
