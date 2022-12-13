From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc: 7.20.2 -> 7.20.5
Date: Tue, 13 Dec 2022 17:09:19 +0000
Message-ID: <204270.rc1047459623@nixpkgs.nixlore.dev>
In-Reply-To: <204270.patch.06137551e649@nixpkgs.nixlore.dev>
References: <204270@nixpkgs.nixlore.dev> <204270.patch.06137551e649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204270#discussion_r1047459623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
> @@ -26,7 +26,7 @@
>  
>  let
>    majorVersion = "7.20";
> -  minorVersion = "2";
> +  minorVersion = "5";

This could use lib.versions.major/minor/majorMinor
