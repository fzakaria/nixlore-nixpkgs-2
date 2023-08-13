From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duperemove: 0.11.3 -> 0.12
Date: Sun, 13 Aug 2023 08:32:53 +0000
Message-ID: <244860.rc1292717006@nixpkgs.nixlore.dev>
In-Reply-To: <244860.rc1292494508@nixpkgs.nixlore.dev>
References: <244860@nixpkgs.nixlore.dev> <244860.rc1292494508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244860#discussion_r1292717006
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/duperemove/default.nix b/pkgs/tools/filesystems/duperemove/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "0.12";
>  
>    src = fetchFromGitHub {
>      owner = "markfasheh";
>      repo = "duperemove";
>      rev = "v${version}";
> -    sha256 = "sha256-WjUM52IqMDvBzeGHo7p4JcvMO5iPWPVOr8GJ3RSsnUs=";
> +    hash = "sha256-VPwcWAENCRnU51F78FhMPjQZaCTewQRUdeFwK1blJbs";

Sounds reasonable :)
