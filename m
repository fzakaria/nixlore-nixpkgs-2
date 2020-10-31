From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envchain: init at 1.0.1
Date: Sat, 31 Oct 2020 23:06:15 +0000
Message-ID: <99978.rc515550601@nixpkgs.nixlore.dev>
In-Reply-To: <99978.patch.dc83d21140cb@nixpkgs.nixlore.dev>
References: <99978@nixpkgs.nixlore.dev> <99978.patch.dc83d21140cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99978#discussion_r515550601
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/envchain/default.nix b/pkgs/tools/misc/envchain/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  meta = {
> +    description = "Set environment variables with macOS keychain or D-Bus secret service";
> +    homepage = "https://github.com/sorah/envchain";
> +    license = stdenv.lib.licenses.mit;
> +    platforms =
> +      with stdenv.lib;
> +      platforms.linux ++ platforms.darwin;

```suggestion
    platforms = stdenv.lib.platforms.unix;
```
