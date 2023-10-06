From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imhex: 1.30.1 -> unstable-2023-10-01
Date: Fri, 06 Oct 2023 16:56:08 +0000
Message-ID: <258964.rc1348980220@nixpkgs.nixlore.dev>
In-Reply-To: <258964.rc1347710028@nixpkgs.nixlore.dev>
References: <258964@nixpkgs.nixlore.dev> <258964.rc1347710028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258964#discussion_r1348980220
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -22,12 +22,15 @@
>  }:
>  
>  let
> -  version = "1.30.1";
> +  # FIXME: https://github.com/NixOS/nixpkgs/pull/258964
> +  # Currently unstable, because

Seems to be a mistake, is this ok?
```
  # FIXME: unstable, stable needs #252945 (details in #258964)
  # Next version bump should be stabilized
```
