From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 00:49:27 +0000
Message-ID: <209620.rc1064230856@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186745@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064230856
X-GitHub-Login: abathur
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

I'm invoking osh from oil 0.12.0 (the version in nixpkgs master is 0.12.9).

The error message I saw was committed more-recently than the oil resholve is currently using, so I guess the message has changed but it would still be an error (unless it's been fixed between 0.12.0 and 0.12.9).
