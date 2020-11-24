From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] svtplay-dl: 2.7 -> 2.8
Date: Tue, 24 Nov 2020 16:04:21 +0000
Message-ID: <104777.rc529687077@nixpkgs.nixlore.dev>
In-Reply-To: <104777.patch.9a515a9d4589@nixpkgs.nixlore.dev>
References: <104777@nixpkgs.nixlore.dev> <104777.patch.9a515a9d4589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104777#discussion_r529687077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -43,9 +43,10 @@ in stdenv.mkDerivation rec {
>  
>    meta = with stdenv.lib; {
>      homepage = "https://github.com/spaam/svtplay-dl";
> -    description = "Command-line tool to download videos from svtplay.se and other sites";
> +    description =
> +      "Command-line tool to download videos from svtplay.se and other sites";

```suggestion
    description = "Command-line tool to download videos from svtplay.se and other sites";
```
