From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Thu, 18 Mar 2021 14:56:16 +0000
Message-ID: <116717.rc596949633@nixpkgs.nixlore.dev>
In-Reply-To: <116717.rc596835210@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev> <116717.rc596835210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#discussion_r596949633
X-GitHub-Login: ghost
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

By the way all your comments are on a file that was not actually changed. Feel free to make a PR to improve the jdk{11,13,14,15} packages, but this is not the topic of this PR.
