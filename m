From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.14
Date: Fri, 06 Oct 2023 01:25:32 +0000
Message-ID: <257156.rc1348153396@nixpkgs.nixlore.dev>
In-Reply-To: <257156.patch.a2a68253ef04@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev> <257156.patch.a2a68253ef04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156#discussion_r1348153396
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, freetype
> +, wafHook
> +, python3
> +, libXmu
> +, glew-egl
> +, ucs-fonts
> +}:
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
}:

stdenv.mkDerivation (finalAttrs: {
```
