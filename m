From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanshi: 1.2.0 -> 1.3.0
Date: Wed, 28 Sep 2022 02:16:31 +0000
Message-ID: <193266.rc981877714@nixpkgs.nixlore.dev>
In-Reply-To: <193266.rc981858791@nixpkgs.nixlore.dev>
References: <193266@nixpkgs.nixlore.dev> <193266.rc981858791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193266#discussion_r981877714
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/kanshi/default.nix b/pkgs/tools/wayland/kanshi/default.nix
> @@ -1,31 +1,32 @@
> [...]
>      pkg-config
>    ];
>    nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
> -  buildInputs = [ wayland ];
> +  buildInputs = [ wayland libvarlink ];
>  
>    meta = with lib; {
>      homepage = "https://github.com/emersion/kanshi";

done!
