From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: fix youtube.com download throttling
Date: Wed, 10 Nov 2021 22:38:36 +0000
Message-ID: <145422.rc747040774@nixpkgs.nixlore.dev>
In-Reply-To: <145422.patch.f21e29d83b4b@nixpkgs.nixlore.dev>
References: <145422@nixpkgs.nixlore.dev> <145422.patch.f21e29d83b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145422#discussion_r747040774
X-GitHub-Login: AndersonTorres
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

Explain the raison d'être (pardon my français) or this patch with a comment. It keeps the hammer bots happy.
