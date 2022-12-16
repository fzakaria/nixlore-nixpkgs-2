From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: unstable-2022-08-30 -> 2.0.0
Date: Fri, 16 Dec 2022 19:03:40 +0000
Message-ID: <206432.rc1051069489@nixpkgs.nixlore.dev>
In-Reply-To: <206432.patch.8e94a4368799@nixpkgs.nixlore.dev>
References: <206432@nixpkgs.nixlore.dev> <206432.patch.8e94a4368799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206432#discussion_r1051069489
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = with lib; {
>      homepage = "https://sioyek.info/";
>      description = "A PDF viewer designed for research papers and technical books";
> -    changelog = "https://github.com/ahrm/sioyek/releases/tag/v1.5.0";
> +    changelog = "https://github.com/ahrm/sioyek/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/ahrm/sioyek/releases/tag/v${finalAttrs.version}";
```
