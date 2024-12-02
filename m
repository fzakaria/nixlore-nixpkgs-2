From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Mon, 02 Dec 2024 07:00:56 +0000
Message-ID: <198613.rc1865320288@nixpkgs.nixlore.dev>
In-Reply-To: <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.patch.fba0d7a64ff6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1865320288
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = ''
> +      A fast, portable and lightweight library for engraving Music Encoding Initiative (MEI) digital scores into SVG images.
> +    '';

```suggestion
    description = "Fast, portable and lightweight library for engraving Music Encoding Initiative (MEI) digital scores into SVG images";
```
