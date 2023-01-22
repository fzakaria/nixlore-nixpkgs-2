From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 17:35:22 +0000
Message-ID: <212032.rc1083511773@nixpkgs.nixlore.dev>
In-Reply-To: <212032.rc1083493021@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.rc1083493021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083511773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -56,6 +58,7 @@
>  
>  let
>    python = python3.withPackages (p: with p; [
> +    markdown # can be removed when gi-docgen >= 2022.2

yes, after rebasing.
