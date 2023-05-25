From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsxiv: 30 -> 31
Date: Thu, 25 May 2023 11:10:47 +0000
Message-ID: <233968.rc1205359147@nixpkgs.nixlore.dev>
In-Reply-To: <233968.patch.802798a5604f@nixpkgs.nixlore.dev>
References: <233968@nixpkgs.nixlore.dev> <233968.patch.802798a5604f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233968#discussion_r1205359147
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nsxiv/default.nix b/pkgs/applications/graphics/nsxiv/default.nix
> @@ -71,5 +62,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ AndersonTorres sikmir ];
>      platforms = platforms.unix;
> +    change = "https://codeberg.org/nsxiv/nsxiv/src/tag/${src.rev}/etc/CHANGELOG.md";

```suggestion
    changelog = "https://codeberg.org/nsxiv/nsxiv/src/tag/${src.rev}/etc/CHANGELOG.md";
```
