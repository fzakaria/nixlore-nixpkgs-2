From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 11:37:24 +0000
Message-ID: <192649.rc989990847@nixpkgs.nixlore.dev>
In-Reply-To: <192649.patch.2c5c239958bc@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.patch.2c5c239958bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r989990847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "2.0.0.AM26";
> +
> +  src = fetchzip {
> +    url = "https://dlcdn.apache.org//directory/apacheds/dist/${version}/apacheds-${version}.zip";
> +    sha256 = "sha256-36kDvfSy5rt/3+nivEFTepnIKf6sX0NTgPRm28M+1v4=";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

makeWrapper goes into nativeBuildInputs.
