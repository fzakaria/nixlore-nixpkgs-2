From: "jaminW55" <jaminW55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Sat, 19 Aug 2023 20:26:56 +0000
Message-ID: <250029.rc1299255853@nixpkgs.nixlore.dev>
In-Reply-To: <250029.rc1299137091@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev> <250029.rc1299137091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#discussion_r1299255853
X-GitHub-Login: jaminW55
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

Added.
