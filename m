From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-mainline: 844 -> 882
Date: Tue, 18 Jan 2022 06:27:34 +0000
Message-ID: <155091.rc786446062@nixpkgs.nixlore.dev>
In-Reply-To: <155091.rc786337475@nixpkgs.nixlore.dev>
References: <155091@nixpkgs.nixlore.dev> <155091.rc786337475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155091#discussion_r786446062
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/yuzu/default.nix b/pkgs/misc/emulators/yuzu/default.nix
> @@ -16,7 +16,7 @@ in {
>    };
>    early-access = libsForQt5.callPackage ./base.nix rec {
>      pname = "yuzu-ea";
> -    version = "2156";
> +    version = "2397";
>      branchName = branch;
>      src = fetchFromGitHub {

Oh, sorry, I must have missed that. That also explains why the EA version built successfully.
