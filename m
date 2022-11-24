From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] loupe: init at unstable-2023-03-14
Date: Thu, 24 Nov 2022 16:29:34 +0000
Message-ID: <202692.rc1031689286@nixpkgs.nixlore.dev>
In-Reply-To: <202692.rc1031680308@nixpkgs.nixlore.dev>
References: <202692@nixpkgs.nixlore.dev> <202692.rc1031680308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202692#discussion_r1031689286
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/loupe/default.nix b/pkgs/applications/graphics/loupe/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.gnome.org/BrainBlasted/loupe/";
> +    description = "A simple image viewer application written with GTK4 and Rust";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ jk ];
> +    platforms = [ "x86_64-linux" ];

Probably does but there's not much docs and that's the only platform I've tried so far
