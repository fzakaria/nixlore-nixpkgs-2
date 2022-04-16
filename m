From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 3.9.4 -> 3.9.5
Date: Sat, 16 Apr 2022 22:57:54 +0000
Message-ID: <168967.rc851679675@nixpkgs.nixlore.dev>
In-Reply-To: <168967.rc851679213@nixpkgs.nixlore.dev>
References: <168967@nixpkgs.nixlore.dev> <168967.rc851679213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168967#discussion_r851679675
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/spotdl/default.nix b/pkgs/tools/audio/spotdl/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "3.9.5";
>  
>    src = fetchFromGitHub {
>      owner = "spotDL";
>      repo = "spotify-downloader";
> -    rev = "v${version}";
> -    sha256 = "sha256-PJ9m+697bdrhHZ80wJvL6V366Vn3tmPfioK1sZAyB/Q=";
> +    rev = "refs/tags/v${version}";

@SuperSandro2000 yes https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
