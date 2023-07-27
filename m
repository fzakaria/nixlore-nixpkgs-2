From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onthespot: init at 0.5
Date: Thu, 27 Jul 2023 09:43:16 +0000
Message-ID: <245501.rc1276027201@nixpkgs.nixlore.dev>
In-Reply-To: <245501.patch.446c03f5d80e@nixpkgs.nixlore.dev>
References: <245501@nixpkgs.nixlore.dev> <245501.patch.446c03f5d80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245501#discussion_r1276027201
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onthespot/default.nix b/pkgs/applications/misc/onthespot/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = " QT based Spotify music downloader written in Python";
> +    homepage = "https://github.com/casualsnek/onthespot";
> +    license = with licenses; gpl2;
> +    maintainers = with maintainers; [ onny ];

```suggestion
    maintainers = with lib.maintainers; [ onny ];
```
