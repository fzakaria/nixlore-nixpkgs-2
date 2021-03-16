From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:36:40 +0000
Message-ID: <116493.rc595127738@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594962984@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594962984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127738
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi-packages/pdfreader/default.nix b/pkgs/applications/video/kodi-packages/pdfreader/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    repo = "plugin.image.pdfreader";
> +    rev = "v${version}";
> +    sha256 = "0nkqhlm1gyagq6xpdgqvd5qxyr2ngpml9smdmzfabc8b972mwjml";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://forum.kodi.tv/showthread.php?tid=187421";
> +    description = "A comic book reader";

The original author would have to speak to that. I'll track down the license in a future PR. Will leave as is for now.
