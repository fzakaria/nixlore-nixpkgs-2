From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Sat, 19 Aug 2023 06:47:38 +0000
Message-ID: <250029.rc1299137091@nixpkgs.nixlore.dev>
In-Reply-To: <250029.r1585582241@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev> <250029.r1585582241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#discussion_r1299137091
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gazou/default.nix b/pkgs/development/tools/gazou/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cmakeArgs = [
> +    "-DGUI=ON"
> +  ];
> +
> +  meta = {
> +    description = "A OCR for Japanese and Chinese Characters";
> +    license = lib.licenses.gpl3Only;

Please als add a `homepage`, if there is none, please linkt the source repo.
