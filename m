From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delta: 0.16.4 -> 0.16.5, add figsoda as a maintainer
Date: Sun, 04 Jun 2023 21:47:21 +0000
Message-ID: <235772.rc1217179563@nixpkgs.nixlore.dev>
In-Reply-To: <235772.patch.604210ed34ed@nixpkgs.nixlore.dev>
References: <235772@nixpkgs.nixlore.dev> <235772.patch.604210ed34ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235772#discussion_r1217179563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/delta/default.nix b/pkgs/applications/version-management/delta/default.nix
> @@ -44,6 +53,6 @@ rustPlatform.buildRustPackage rec {
>      description = "A syntax-highlighting pager for git";
>      changelog = "https://github.com/dandavison/delta/releases/tag/${version}";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ marsam zowoq SuperSandro2000 ];
> +    maintainers = with maintainers; [ marsam zowoq SuperSandro2000 figsoda ];

We don't really need 4 super active maintainers here
