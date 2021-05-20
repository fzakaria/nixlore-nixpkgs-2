From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-unwrapped: 20.09 backport: 1.1.26.501 -> 1.1.55.498
Date: Thu, 20 May 2021 00:53:25 +0000
Message-ID: <121553.rc635674457@nixpkgs.nixlore.dev>
In-Reply-To: <121553.patch.a82afb32474d@nixpkgs.nixlore.dev>
References: <121553@nixpkgs.nixlore.dev> <121553.patch.a82afb32474d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121553#discussion_r635674457
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -64,7 +69,7 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  pname = "spotify";
> +  pname = "spotify-unwrapped";

```suggestion
  pname = "spotify";
```
