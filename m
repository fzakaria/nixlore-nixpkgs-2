From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsndfile: enable MP3 support, fix sndfile-play, 1.1.0 -> 1.2.0
Date: Fri, 17 Feb 2023 17:12:30 +0000
Message-ID: <216507.rc1110097874@nixpkgs.nixlore.dev>
In-Reply-To: <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
References: <216507@nixpkgs.nixlore.dev> <216507.patch.15b78e83f092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216507#discussion_r1110097874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31406,6 +31406,10 @@ with pkgs;
>      jack = libjack2;
>    };
>  
> +  libmpg123 = mpg123.override {

I think this should rather be an extra output or passthru rather than another top level attr
