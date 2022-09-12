From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/gear: 22.08.0 -> 22.08.1
Date: Mon, 12 Sep 2022 21:08:25 +0000
Message-ID: <190334.rc968932430@nixpkgs.nixlore.dev>
In-Reply-To: <190334.patch.953918a0f9d7@nixpkgs.nixlore.dev>
References: <190334@nixpkgs.nixlore.dev> <190334.patch.953918a0f9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190334#discussion_r968932430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
> @@ -29,12 +29,12 @@ let
>    };
>  in mkDerivation rec {
>    pname = "trojita";
> -  version = "unstable-2020-07-06";
> +  version = "unstable-2022-08-22";
>  
>    src = fetchgit {

Please use fetchFromGitLab
