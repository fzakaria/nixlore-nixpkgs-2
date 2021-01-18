From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:54:38 +0000
Message-ID: <104849.rc559749620@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.8a6f832890da@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.8a6f832890da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/rzip/default.nix b/pkgs/tools/compression/rzip/default.nix
> @@ -16,10 +19,10 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> -  meta = {
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
