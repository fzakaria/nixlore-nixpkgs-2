From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 18 Feb 2022 22:56:04 +0000
Message-ID: <160782.rc810388568@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.499da440d7c6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.499da440d7c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810388568
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyuv/default.nix b/pkgs/development/libraries/libyuv/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://chromium.googlesource.com/libyuv/libyuv.git";
> +    rev = "refs/heads/stable";
> +    sha256 = "sha256-DtRYoaAXb9ZD2OLiKbzKzH5vzuu+Lzu4eHaDgPB9hjU=";
> +  };
> +
> +  patches = [ ./pkg-config.patch ];

Have you attempted to upstream this patch? If not, i think we should. Also, a comment explaining why we need it might be nice.
