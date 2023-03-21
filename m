From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rootbar: mark broken on darwin
Date: Tue, 21 Mar 2023 06:55:07 +0000
Message-ID: <222294.rc1142952432@nixpkgs.nixlore.dev>
In-Reply-To: <222294.patch.57fcc3386c99@nixpkgs.nixlore.dev>
References: <222294@nixpkgs.nixlore.dev> <222294.patch.57fcc3386c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222294#discussion_r1142952432
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rootbar/default.nix b/pkgs/applications/misc/rootbar/default.nix
> @@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

```suggestion
    platforms = platforms.linux;
```
