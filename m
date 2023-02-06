From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moolticute: 0.55.0 -> 1.01.0. hughobrien as maintainer.
Date: Mon, 06 Feb 2023 23:11:43 +0000
Message-ID: <206185.rc1098014102@nixpkgs.nixlore.dev>
In-Reply-To: <206185.patch.d48fad16c375@nixpkgs.nixlore.dev>
References: <206185@nixpkgs.nixlore.dev> <206185.patch.d48fad16c375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206185#discussion_r1098014102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/moolticute/default.nix b/pkgs/applications/misc/moolticute/default.nix
> @@ -40,7 +40,11 @@ mkDerivation rec {
> [...]
>      homepage = "https://github.com/mooltipass/moolticute";
>      license = licenses.gpl3Plus;
> -    maintainers = [ maintainers.kirikaza ];
> +    maintainers =
> +      [
> +        maintainers.kirikaza
> +        maintainers.hughobrien
> +      ];

```suggestion
    maintainers = with maintainers; [ kirikaza hughobrien ];
```
