From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rec: init at 0.5.2
Date: Fri, 07 May 2021 22:35:21 +0000
Message-ID: <121699.rc628582100@nixpkgs.nixlore.dev>
In-Reply-To: <121699.rc628578923@nixpkgs.nixlore.dev>
References: <121699@nixpkgs.nixlore.dev> <121699.rc628578923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121699#discussion_r628582100
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/t-rec/default.nix b/pkgs/misc/t-rec/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  binPath = lib.makeBinPath [
> +    imagemagick
> +    ffmpeg
> +  ];
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "t-rec";
> +  version = "0.5.2";

Hi! We have the excellent @r-ryantm which creates PRs automatically updating a large number of packages in nixpkgs.

Thanks for this PR @Hoverbear, I'm very interested in using it. Would you like to push a version bump before we merge, or just go ahead and hit the big green button?
