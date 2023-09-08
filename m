From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: fix reference to getopt in wrapper
Date: Fri, 08 Sep 2023 23:14:44 +0000
Message-ID: <254108.rc1320417308@nixpkgs.nixlore.dev>
In-Reply-To: <254108.rc1320415400@nixpkgs.nixlore.dev>
References: <254108@nixpkgs.nixlore.dev> <254108.rc1320415400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254108#discussion_r1320417308
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/audiobookshelf/wrapper.nix b/pkgs/servers/audiobookshelf/wrapper.nix
> @@ -44,7 +44,7 @@
>            ;;
>          --help|-h)
>            echo "Usage: audiobookshelf [--host <host>] [--port <port>] [--metadata <dir>] [--config <dir>]"
> -          shift
> +          exit 0

Yeah that was probably a copy paste mistake
