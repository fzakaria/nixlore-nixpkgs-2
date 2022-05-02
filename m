From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] raspberry pi packages: pass through version info for auto-updates, first batch of auto-updates
Date: Mon, 02 May 2022 19:57:18 +0000
Message-ID: <171308.rc863143408@nixpkgs.nixlore.dev>
In-Reply-To: <171308.patch.79061fa894c4@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev> <171308.patch.79061fa894c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308#discussion_r863143408
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
> @@ -1,15 +1,21 @@
>  { lib, stdenvNoCC, fetchFromGitHub }:
>  
> +let verinfo = {
> +  # version = "2022-01-06";

note: I took the easy way out here and changed the external package version. Not sure this was the right call.
