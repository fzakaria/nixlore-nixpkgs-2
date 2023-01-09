From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaxtomp3: use resholve not PATH
Date: Mon, 09 Jan 2023 00:38:16 +0000
Message-ID: <209620.rc1064229343@nixpkgs.nixlore.dev>
In-Reply-To: <209620.rc1064186745@nixpkgs.nixlore.dev>
References: <209620@nixpkgs.nixlore.dev> <209620.rc1064186745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209620#discussion_r1064229343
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

[not quite](https://github.com/NixOS/nixpkgs/files/10369836/77l4hw337g8c7zfczzs0dsww8sj96hi9-aaxtomp3-1.3.log), let me test it out with some different versions
