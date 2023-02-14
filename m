From: "slinlee" <slinlee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhs: fix #208002 add chromium dependency
Date: Tue, 14 Feb 2023 03:44:48 +0000
Message-ID: <216224.rc1105259108@nixpkgs.nixlore.dev>
In-Reply-To: <216224.rc1105194298@nixpkgs.nixlore.dev>
References: <216224@nixpkgs.nixlore.dev> <216224.rc1105194298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216224#discussion_r1105259108
X-GitHub-Login: slinlee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vhs/default.nix b/pkgs/applications/misc/vhs/default.nix
> @@ -14,12 +14,12 @@ buildGoModule rec {
>    vendorHash = "sha256-9nkRr5Jh1nbI+XXbPj9KB0ZbLybv5JUVovpB311fO38=";
>  
>    nativeBuildInputs = [ installShellFiles makeWrapper ];
> -  buildInputs = [ ttyd ffmpeg ];
> +  buildInputs = [ ttyd ffmpeg chromium ];

@NickCao Thanks, I removed them, tested and pushed again.
