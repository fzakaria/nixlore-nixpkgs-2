From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:36:01 +0000
Message-ID: <119443.rc613445617@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613445617
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ln -s -r "$src/client" "$out/share/"
> +    ln -s -r "$src/webassets" "$out/share/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A self-hosted podcast manager to download episodes as soon as they become live";
> +    homepage = "https://github.com/akhilrex/podgrab";
> +    license = licenses.gpl3;

Prefer the gpl3Plus or gpl3Only attributes; I think this one is gpl3Only because it's not called out as being "GPL 3 or any later version".
