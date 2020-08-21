From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddy: init at 2020/04/16
Date: Fri, 21 Aug 2020 12:58:08 +0000
Message-ID: <95857.rc474679900@nixpkgs.nixlore.dev>
In-Reply-To: <95857.patch.868686b79aa2@nixpkgs.nixlore.dev>
References: <95857@nixpkgs.nixlore.dev> <95857.patch.868686b79aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95857#discussion_r474679900
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    python37Packages.rfc3987
> +    python37Packages.JPype1
> +    python37Packages.pyqt5
> +  ];
> +
> +  doCheck = false;
> +
> +  HOME = "/tmp";

Also, please explain.
