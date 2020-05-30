From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act: 0.2.8 -> 0.2.9
Date: Sat, 30 May 2020 18:36:56 +0000
Message-ID: <89228.rc432877179@nixpkgs.nixlore.dev>
In-Reply-To: <89228.patch.f943f002c74d@nixpkgs.nixlore.dev>
References: <89228@nixpkgs.nixlore.dev> <89228.patch.f943f002c74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89228#discussion_r432877179
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/act/default.nix b/pkgs/development/tools/misc/act/default.nix
> @@ -2,23 +2,24 @@
> [...]
> +  vendorSha256 = "0qf26g0a2j1mbzlc7xjackww22w9bl1x0iw3q1x6kq7fp8xiwhdn";
>  
>    buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
>  
>    meta = with lib; {
>      description = "Run your GitHub Actions locally";
>      homepage = "https://github.com/nektos/act";
> +    changelog = "https://github.com/nektos/act/releases/tag/v${version}";

@marsam Interesting. I saw `meta.changelog` mentioned in the manuals, but seldom saw it being used. Is there any policy/convention for adding this to projects (for examples, ones that have nice changelogs in their release descriptions), or is this just a matter of personal preference?
