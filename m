From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:37:04 +0000
Message-ID: <116493.rc595128044@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594963472@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594963472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595128044
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/joystick/default.nix b/pkgs/applications/video/kodi-packages/joystick/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xbmc";
> +    repo = namespace;
> +    rev = "${version}-${rel}";
> +    sha256 = "1dhj4afr9kj938xx70fq5r409mz6lbw4n581ljvdjj9lq7akc914";
> +  };
> +
> +  meta = with lib; {

I left code formatting as is for now. I would like to go through and run a code formatter over the whole thing at some point.
