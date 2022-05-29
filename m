From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httm: 0.10.10 -> 0.10.12
Date: Sun, 29 May 2022 23:37:02 +0000
Message-ID: <175340.rc884339630@nixpkgs.nixlore.dev>
In-Reply-To: <175340.patch.6b1b89f6b60e@nixpkgs.nixlore.dev>
References: <175340@nixpkgs.nixlore.dev> <175340.patch.6b1b89f6b60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175340#discussion_r884339630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/httm/default.nix b/pkgs/tools/filesystems/httm/default.nix
> @@ -27,6 +31,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/kimono-koans/httm";
>      license = licenses.mpl20;
>      platforms = platforms.unix;
> -    maintainers = with maintainers; [ wyndon ];
> +    maintainers = with maintainers; [wyndon];

```suggestion
    maintainers = with maintainers; [ wyndon ];
```
