From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7.3.3 -> 7.4
Date: Wed, 16 Feb 2022 16:33:48 +0000
Message-ID: <159226.rc808205354@nixpkgs.nixlore.dev>
In-Reply-To: <159226.rc806713340@nixpkgs.nixlore.dev>
References: <159226@nixpkgs.nixlore.dev> <159226.rc806713340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159226#discussion_r808205354
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -38,7 +38,8 @@ let
>          | sh
>      '';
>      outputHashMode = "recursive";
> -    outputHash = "sha256-1TWySkS8w7L6Q+V946kcLOnM4hL3fieFvLrF5BZAlh4=";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-GjBUwJxeyJA6vGrPQVtNpcHb4CJlNlY4kHt1PT21xjo=";

Thanks for the tip. I'll use `lib.fakeHash` in the future.
