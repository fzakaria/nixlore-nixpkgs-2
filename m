From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 00:00:47 +0000
Message-ID: <209620.rc1064224111@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186745@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064224111
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
> @@ -36,17 +27,51 @@ stdenv.mkDerivation rec {
>      hash = "sha256-7a9ZVvobWH/gPxa3cFiPL+vlu8h1Dxtcq0trm3HzlQg=";
>    };
>  
> -  dontBuild = false;
> +  # use whitespace to show osh arithmetic is not file redirection

yeah, it is 100% an upstream bug; see the commit message, when I figure out how to reproduce the issue with osh, I will report it upstream
