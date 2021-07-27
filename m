From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: 5.15.3 -> 5.15.5
Date: Tue, 27 Jul 2021 08:39:36 +0000
Message-ID: <131123.rc677242546@nixpkgs.nixlore.dev>
In-Reply-To: <131123.rc675197574@nixpkgs.nixlore.dev>
References: <131123@nixpkgs.nixlore.dev> <131123.rc675197574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131123#discussion_r677242546
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -49,21 +49,17 @@ let
> [...]
>        in
>        {
>          version = "${branchName}-${lib.substring 0 7 rev}";
>  
>          src = fetchgit {
>            url = "https://github.com/qt/qtwebengine.git";
> -          sha256 = "1vdgxfbmx4z4qrm2g61dl64gqn3fv5f83jwpp7h1gyfx5z2qvfmv";
> +          sha256 = "12wf30d34sgn82mbz91xybxyn3j1mhvxda452cfkxm232n1f2kjb";

I can't reproduce with any of the hashes. That is probably I am using macOS to build. I guess let's ignore this for now and we'll fix the issue later when Qt 5.15 is enabled for darwin (currently 5.12 is used).
