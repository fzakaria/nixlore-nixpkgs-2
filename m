From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexchat: 2.14.3 -> 2.16.0
Date: Wed, 13 Oct 2021 20:08:52 +0000
Message-ID: <141530.rc728409401@nixpkgs.nixlore.dev>
In-Reply-To: <141530.patch.f99f734f2b08@nixpkgs.nixlore.dev>
References: <141530@nixpkgs.nixlore.dev> <141530.patch.f99f734f2b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141530#discussion_r728409401
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/hexchat/default.nix b/pkgs/applications/networking/irc/hexchat/default.nix
> @@ -7,19 +7,19 @@
> [...]
>      owner = "hexchat";
>      repo = "hexchat";
>      rev = "v${version}";
> -    sha256 = "08kvp0dcn3bvmlqcfp9312075bwkqkpa8m7zybr88pfp210gfl85";
> +    sha256 = "08zhlf9d3xdis62byxzgizhfg8kbppxl7cgxkzhwdc1srpj7vpx6";
>    };
>  
>    nativeBuildInputs = [ meson ninja pkg-config ];

Missing `makeWrapper`.
