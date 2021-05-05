From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 05 May 2021 20:58:43 +0000
Message-ID: <121601.rc626892903@nixpkgs.nixlore.dev>
In-Reply-To: <121601.rc626801779@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.rc626801779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r626892903
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +    [1]: https://www.segger.com/downloads/jlink/JLink_Linux_V720_x86_64.tgz
> +    [2]: https://www.segger.com/purchase/licensing/
> +  '';
> +
> +in stdenv.mkDerivation {
> +  pname = "segger-jlink";
> +  version = "7.20";

I was a bit hesitant, because the website officially uses that form. But given that it is really the download link that does not specify this better, it would be a cosmetic thing at best, so I went with your approach in the end.
