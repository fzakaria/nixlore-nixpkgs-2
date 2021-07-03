From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Sat, 03 Jul 2021 20:54:36 +0000
Message-ID: <127389.rc663407997@nixpkgs.nixlore.dev>
In-Reply-To: <127389.rc660952737@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev> <127389.rc660952737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#discussion_r663407997
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
> @@ -28,7 +28,7 @@ existing packages here and modify it as necessary.
>  
>  let
>  
> -  minQtVersion = "5.14";

Yeah 254a1f32a6a4664b7a6072c9f7419f1802b3a5a5 needs to be reverted, the patch would technically still apply, but in reverse (and there is a comment on that commit mentioning that the change is in 5.83). The patch applying only if reversed causes nix to panic and bail out.
