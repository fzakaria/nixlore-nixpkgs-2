From: "willemml" <willemml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Thu, 05 Jan 2023 17:47:03 +0000
Message-ID: <209086.rc1062735091@nixpkgs.nixlore.dev>
In-Reply-To: <209086.rc1062733869@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev> <209086.rc1062733869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#discussion_r1062735091
X-GitHub-Login: willemml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -1,249 +1,30 @@
> [...]
> -
>    meta = with lib; {
>      description = "Cross-platform media player and streaming server";
>      homepage = "http://www.videolan.org/vlc/";
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
> -    platforms = platforms.linux;
> +    platforms = with platforms; [ darwin linux ];

Ahh, thank you, I was just reading through the nix docs to figure out why `//` wasn't working...
