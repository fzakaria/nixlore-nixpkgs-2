From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Fri, 27 May 2022 00:41:46 +0000
Message-ID: <174578.rc883187253@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882012934@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882012934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r883187253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/update-utils.nix b/pkgs/applications/office/libreoffice/darwin/update-utils.nix
> @@ -0,0 +1,54 @@
> +{ lib }:
> +let
> +  # extractLatestVersionFromHtml :: String -> String
> +  extractLatestVersionFromHtml = htmlString:

update scripts are usually not written in nix for the reasons I already mentioned.
