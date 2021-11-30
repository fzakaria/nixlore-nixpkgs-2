From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickemu: 2.2.7 -> 3.11 (WfW)
Date: Tue, 30 Nov 2021 16:40:06 +0000
Message-ID: <147948.rc759463986@nixpkgs.nixlore.dev>
In-Reply-To: <147948.patch.19045a3febde@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev> <147948.patch.19045a3febde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948#discussion_r759463986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -2,6 +2,7 @@
>  , fetchFromGitHub
>  , stdenv
>  , makeWrapper
> +, edk2

Did you forgot to use this somewhere?
