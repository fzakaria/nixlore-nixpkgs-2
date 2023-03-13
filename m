From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: Add support for aarch64-linux
Date: Mon, 13 Mar 2023 08:24:47 +0000
Message-ID: <220829.rc1133577134@nixpkgs.nixlore.dev>
In-Reply-To: <220829.patch.5378cbc23de3@nixpkgs.nixlore.dev>
References: <220829@nixpkgs.nixlore.dev> <220829.patch.5378cbc23de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220829#discussion_r1133577134
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -106,6 +114,6 @@ in stdenv.mkDerivation rec {
>      license     = licenses.unfree;
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      maintainers = with maintainers; [ otwieracz badmutex ];
> -    platforms   = [ "x86_64-linux" ];
> +    platforms   = [ "x86_64-linux" "aarch64-linux"];

```suggestion
    platforms   = [ "x86_64-linux" "aarch64-linux" ];
```
