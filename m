From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Thu, 20 Jan 2022 00:54:31 +0000
Message-ID: <152957.rc788265066@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc787040449@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc787040449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r788265066
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  cmakeFlags = [
> +    "-Bcmake_build"
> +    "-Sopensfm/src"
> +  ];
> +  patches = [
> +    ./fix-cmake.patch
> +    ./fix-scripts.patch
> +    ./fix-report-generation.patch

> You can also fetch the patch from the PR. 

Sounds reasonable. ~~Done~~ Done for the fpdf part. I guess I could open a draft PR for cmake changes and do the same

> We have the latest

I thought to check if they use an old one, but in fact they use an alternative package, `fpdf2` =\ Maybe will add it tomorrow
