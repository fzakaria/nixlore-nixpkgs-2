From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mas: 1.8.2 -> 1.8.6
Date: Wed, 16 Feb 2022 21:55:26 +0000
Message-ID: <160382.rc808486683@nixpkgs.nixlore.dev>
In-Reply-To: <160382.patch.e55eb3d376c0@nixpkgs.nixlore.dev>
References: <160382@nixpkgs.nixlore.dev> <160382.patch.e55eb3d376c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160382#discussion_r808486683
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/mas/default.nix b/pkgs/os-specific/darwin/mas/default.nix
> @@ -1,38 +1,44 @@
> [...]
>    meta = with lib; {
>      description = "Mac App Store command line interface";
>      homepage = "https://github.com/mas-cli/mas";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ zachcoyle ];
> -    platforms = platforms.darwin;
> +    maintainers = with maintainers; [ steinybot zachcoyle ];
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];

I removed the 32-bit platforms as they are not supported.
