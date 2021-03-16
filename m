From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:35:58 +0000
Message-ID: <116493.rc595127202@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594961335@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594961335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127202
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/steam-controller/default.nix b/pkgs/applications/video/kodi-packages/steam-controller/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Binary addon for steam controller.";
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ edwtjo ];
> +  };
> +
> +}

I left code formatting as is for now. I would like to go through and run a code formatter over the whole thing at some point.
