From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clip-persist: init at 0.3.1
Date: Sun, 18 Jun 2023 15:00:27 +0000
Message-ID: <238426.rc1233321595@nixpkgs.nixlore.dev>
In-Reply-To: <238426.patch.06af7f745f9a@nixpkgs.nixlore.dev>
References: <238426@nixpkgs.nixlore.dev> <238426.patch.06af7f745f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238426#discussion_r1233321595
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clip-persist/default.nix b/pkgs/tools/wayland/wl-clip-persist/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    wayland
> +  ];
> +
> +  meta = with lib; {

I will not complain about this _today_.
