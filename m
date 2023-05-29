From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {xmake-core-sv,tbox,xmake}: init
Date: Mon, 29 May 2023 06:37:38 +0000
Message-ID: <233523.rc1208970046@nixpkgs.nixlore.dev>
In-Reply-To: <233523.rc1208614539@nixpkgs.nixlore.dev>
References: <233523@nixpkgs.nixlore.dev> <233523.rc1208614539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233523#discussion_r1208970046
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbox/libtbox.pc.in b/pkgs/development/libraries/tbox/libtbox.pc.in
> @@ -0,0 +1,10 @@
> +prefix=@out@


Upstream provides pkgconfig files via `xrepo`，use  `xmake install -o xxx` to get .pc file (and the binary）


We use [xmake.sh](https://github.com/xmake-io/xmake.sh) to build tbox, currently does not support exporting `.pc` file
