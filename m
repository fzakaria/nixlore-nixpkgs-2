From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Thu, 18 Mar 2021 12:48:41 +0000
Message-ID: <116717.rc596835210@nixpkgs.nixlore.dev>
In-Reply-To: <116717.patch.5f84520f7d4c@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev> <116717.patch.5f84520f7d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#discussion_r596835210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/15.nix b/pkgs/development/compilers/openjdk/15.nix
> @@ -0,0 +1,158 @@
> [...]
> +    disallowedReferences = [ openjdk15-bootstrap ];
> +
> +    meta = with lib; {
> +      homepage = "https://openjdk.java.net/";
> +      license = licenses.gpl2;
> +      description = "The open-source Java Development Kit";
> +      maintainers = with maintainers; [ edwtjo ];
> +      platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" ];

Maybe simply only linux instead of 5 arches of it?
