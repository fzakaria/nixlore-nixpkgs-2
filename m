From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxsession: init at 0.5.5
Date: Wed, 22 Jul 2020 15:39:09 +0000
Message-ID: <93645.rc458887818@nixpkgs.nixlore.dev>
In-Reply-To: <93645.rc458851005@nixpkgs.nixlore.dev>
References: <93645@nixpkgs.nixlore.dev> <93645.rc458851005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93645#discussion_r458887818
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxsession/default.nix b/pkgs/desktops/lxde/core/lxsession/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  preConfigure = "./autogen.sh";
> +
> +  meta = with lib; {
> +    description = "Classic LXDE session manager";
> +    license = licenses.gpl2;
> +    homepage = "http://git.lxde.org/gitweb/?p=lxde/lxsession.git";

Fixed.
