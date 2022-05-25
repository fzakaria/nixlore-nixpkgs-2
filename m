From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 19:43:09 +0000
Message-ID: <174578.rc882049063@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882012934@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882012934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882049063
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/update-utils.nix b/pkgs/applications/office/libreoffice/darwin/update-utils.nix
> @@ -0,0 +1,54 @@
> +{ lib }:
> +let
> +  # extractLatestVersionFromHtml :: String -> String
> +  extractLatestVersionFromHtml = htmlString:

I wanted to write the complete update-script in nix because it integrates much better with changes to the derivation. In addition, I wanted to try out a test-driven approach with nixt and I quite like it.

 If I were to write it in bash, pup would obviously be a good choice.
