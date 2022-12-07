From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmsd: init at 1.12.1 with module
Date: Wed, 07 Dec 2022 23:46:15 +0000
Message-ID: <196965.rc1042787674@nixpkgs.nixlore.dev>
In-Reply-To: <196965.rc1039031625@nixpkgs.nixlore.dev>
References: <196965@nixpkgs.nixlore.dev> <196965.rc1039031625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196965#discussion_r1042787674
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mmsd-tng/default.nix b/pkgs/tools/networking/mmsd-tng/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Multimedia Messaging Service Daemon - The Next Generation";
> +    homepage = "https://gitlab.com/kop316/mmsd";
> +    license = licenses.gpl2;

Thanks
