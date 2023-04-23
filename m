From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: 1.0.2 -> 1.0.4
Date: Sun, 23 Apr 2023 19:17:52 +0000
Message-ID: <227234.rc1174630480@nixpkgs.nixlore.dev>
In-Reply-To: <227234.rc1174627504@nixpkgs.nixlore.dev>
References: <227234@nixpkgs.nixlore.dev> <227234.rc1174627504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227234#discussion_r1174630480
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -23,3 +23,4 @@ python3Packages.buildPythonApplication rec {
>      maintainers = [ maintainers.pstn ];
>    };
>  }
> +

You had two newlines and it just needed to be one newline. Right now it's zero newlines (see the red circle thing in the diff). Does that make sense?
