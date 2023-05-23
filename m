From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Tue, 23 May 2023 10:16:04 +0000
Message-ID: <232314.rc1202001097@nixpkgs.nixlore.dev>
In-Reply-To: <232314.rc1197021119@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev> <232314.rc1197021119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#discussion_r1202001097
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      but will not hesitate to make code changes where it is thought of giving
> +      better performance or better portability. In addition, the code will be
> +      gradually simplified and made more uniform and all architecture specific
> +      code will be abstracted away.
> +    '';
> +    homepage = "https://www.vectorcamp.gr/vectorscan/";
> +    changelog = "https://github.com/VectorCamp/vectorscan/blob/${src.rev}/CHANGELOG.md";
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

Darwin now works and we have platforms.unix. => resolving this thread
