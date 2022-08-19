From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Fri, 19 Aug 2022 04:17:50 +0000
Message-ID: <178002.rc949785335@nixpkgs.nixlore.dev>
In-Reply-To: <178002.rc948424487@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev> <178002.rc948424487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#discussion_r949785335
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mangal/default.nix b/pkgs/applications/misc/mangal/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = false; # test fail because of sandbox
> +
> +  meta = with lib; {
> +    description = "A fancy CLI app written in Go which scrapes, downloads and packs manga into different formats";
> +    homepage = "https://github.com/metafates/mangal";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.bertof ];
> +  };

Sorry, I messed up, now I checked that if not set it will be set by default by `buildGoModule`, so you can remove it unless there is a reason to specify custom platforms.
