From: "henkery" <henkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunatask: init at version 1.6.4
Date: Tue, 27 Dec 2022 21:00:57 +0000
Message-ID: <207997.rc1057913761@nixpkgs.nixlore.dev>
In-Reply-To: <207997.rc1057910868@nixpkgs.nixlore.dev>
References: <207997@nixpkgs.nixlore.dev> <207997.rc1057910868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207997#discussion_r1057913761
X-GitHub-Login: henkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lunatask/default.nix b/pkgs/applications/misc/lunatask/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://lunatask.app/download/Lunatask-${version}.AppImage";
> +    sha256 = "sha256-Aw8w4RmVIsZXUtIn8A8VtBLzX+xVFyQvppSpWZJvTpA=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name src;

suggestion taken
