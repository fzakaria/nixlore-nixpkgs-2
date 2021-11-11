From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: fix youtube.com download throttling
Date: Thu, 11 Nov 2021 14:43:16 +0000
Message-ID: <145422.rc747557991@nixpkgs.nixlore.dev>
In-Reply-To: <145422.rc747040774@nixpkgs.nixlore.dev>
References: <145422@nixpkgs.nixlore.dev> <145422.rc747040774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145422#discussion_r747557991
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/youtube-dl/default.nix b/pkgs/tools/misc/youtube-dl/default.nix
> @@ -25,6 +25,14 @@ buildPythonPackage rec {
>      sha256 = "1hqan9h55x9gfdakw554vic68w9gpvhblchwxlw265zxp56hxjrw";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Thanks, good point. Added comment.
