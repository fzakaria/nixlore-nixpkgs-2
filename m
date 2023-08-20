From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: use makeBinPath instead of patching
Date: Sun, 20 Aug 2023 17:21:35 +0000
Message-ID: <250378.rc1299410907@nixpkgs.nixlore.dev>
In-Reply-To: <250378.patch.8bd00717e817@nixpkgs.nixlore.dev>
References: <250378@nixpkgs.nixlore.dev> <250378.patch.8bd00717e817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250378#discussion_r1299410907
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -50,6 +48,7 @@ stdenv.mkDerivation {
>      description = "A tool to visually sign PDF files";
>      homepage = "https://github.com/svenssonaxel/pdf-sign";
>      license = lib.licenses.mit;
> +    mainProgram = "pdf-sign";

:+1:
