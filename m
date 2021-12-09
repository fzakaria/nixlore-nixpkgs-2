From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickemu: 2.2.7 -> 3.11 (WfW)
Date: Thu, 09 Dec 2021 14:21:07 +0000
Message-ID: <147948.rc765834439@nixpkgs.nixlore.dev>
In-Reply-To: <147948.rc759463986@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev> <147948.rc759463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948#discussion_r765834439
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -2,6 +2,7 @@
>  , fetchFromGitHub
>  , stdenv
>  , makeWrapper
> +, edk2

Thanks for the support @SuperSandro2000 and @bobby285271 

I am cancelling this pull request in favor of https://github.com/NixOS/nixpkgs/pull/149409 which solved the OVMF Firmware issue I just encountered.
