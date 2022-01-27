From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phinger-cursors: init at 1.1
Date: Thu, 27 Jan 2022 09:41:05 +0000
Message-ID: <156943.rc793423434@nixpkgs.nixlore.dev>
In-Reply-To: <156943.patch.91d26f50dcb3@nixpkgs.nixlore.dev>
References: <156943@nixpkgs.nixlore.dev> <156943.patch.91d26f50dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156943#discussion_r793423434
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/phinger-cursors/default.nix b/pkgs/data/icons/phinger-cursors/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/icons
> +    cp -r phinger-cursors $out/share/icons
> +    cp -r phinger-cursors-light $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "The most over engineered cursor theme";

```suggestion
    description = "The most over-engineered cursor theme";
```
