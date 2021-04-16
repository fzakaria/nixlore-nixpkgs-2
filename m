From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] richgo: 0.3.3 -> 0.3.6
Date: Fri, 16 Apr 2021 20:52:14 +0000
Message-ID: <111825.rc615116455@nixpkgs.nixlore.dev>
In-Reply-To: <111825.patch.7b0ab727ed33@nixpkgs.nixlore.dev>
References: <111825@nixpkgs.nixlore.dev> <111825.patch.7b0ab727ed33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111825#discussion_r615116455
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/richgo/default.nix b/pkgs/development/tools/richgo/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.3.6";
>  
>    src = fetchFromGitHub {
>      owner = "kyoh86";
>      repo = "richgo";
>      rev = "v${version}";
> -    sha256 = "07ipa54c4mzm6yizgvkm6x5yim1xgv3f0xdxg35qziacdfcwd6m4";
> +    sha256 = "sha256-ehhrJlB0XzLHkspvP6vL8MtrjE12baBFkbqWMD41/Sg=";

not sure what format we use now, please verify that this is correct before merging
