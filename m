From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ckb-next: remove myself from maintainers
Date: Sun, 03 Jul 2022 19:01:41 +0000
Message-ID: <179573.rc912525031@nixpkgs.nixlore.dev>
In-Reply-To: <179573.patch.64f498ae1c95@nixpkgs.nixlore.dev>
References: <179573@nixpkgs.nixlore.dev> <179573.patch.64f498ae1c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179573#discussion_r912525031
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
> @@ -50,6 +50,6 @@ mkDerivation rec {
>      homepage = "https://github.com/ckb-next/ckb-next";
>      license = licenses.gpl2;
>      platforms = platforms.linux;
> -    maintainers = with maintainers; [ kierdavis ];
> +    maintainers = with maintainers; [ ];

```suggestion
    maintainers = with maintainers; [ superherointj ];
```
