From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtype: 2020-09-14 -> 0.3
Date: Wed, 06 Jan 2021 14:27:44 +0000
Message-ID: <108515.rc552662473@nixpkgs.nixlore.dev>
In-Reply-To: <108515.rc552597043@nixpkgs.nixlore.dev>
References: <108515@nixpkgs.nixlore.dev> <108515.rc552597043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108515#discussion_r552662473
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wtype/default.nix b/pkgs/tools/wayland/wtype/default.nix
> @@ -10,18 +11,18 @@
> [...]
> -    rev = "74071228dea4047157ae82960a2541ecc431e4a1";
> -    sha256 = "1ncspxpnbwv1vkfmxs58q7aykjb6skaa1pg5sw5h798pss5j80rd";
> +    rev = "v${version}";
> +    hash = "sha256-8q2PxI3ItR4tsP/KOiSlqnuK4ZSe7OdekheolEFVmys=";
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkg-config wayland ];
> +  nativeBuildInputs = [ meson ninja pkg-config wayland git ];

It looks like the wtype meson build uses `git`: <https://github.com/atx/wtype/blob/master/meson.build#L11>.
