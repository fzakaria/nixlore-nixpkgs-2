From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Tue, 29 Jun 2021 20:47:56 +0000
Message-ID: <127389.rc660952737@nixpkgs.nixlore.dev>
In-Reply-To: <127389.patch.ba8b2d4346c8@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev> <127389.patch.ba8b2d4346c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#discussion_r660952737
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
> @@ -28,7 +28,7 @@ existing packages here and modify it as necessary.
>  
>  let
>  
> -  minQtVersion = "5.14";

It seems `kimageformats` framework has a patch included which fails to apply when rebasing this on top of master because it was already included in `5.83`. Maybe they transformed the warning in an error?
