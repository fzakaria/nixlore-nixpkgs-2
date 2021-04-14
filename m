From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:38:11 +0000
Message-ID: <119443.rc613447267@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613447267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    ln -s -r "$src/webassets" "$out/share/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A self-hosted podcast manager to download episodes as soon as they become live";
> +    homepage = "https://github.com/akhilrex/podgrab";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

```suggestion
    license = licenses.gpl3;
```

gpl3Ony or gpl3Plus?

platforms is set by buildGoModule to all platforms go works on which is a bit smaller than unix.
