From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: remove patch
Date: Wed, 20 Oct 2021 05:45:44 +0000
Message-ID: <142265.rc732432338@nixpkgs.nixlore.dev>
In-Reply-To: <142265.patch.0fe0a8383513@nixpkgs.nixlore.dev>
References: <142265@nixpkgs.nixlore.dev> <142265.patch.0fe0a8383513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142265#discussion_r732432338
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -1,7 +1,7 @@
>  { lib
> -, stdenv
> -, fetchFromGitHub
>  , rustPlatform
> +, fetchFromGitHub
> +, stdenv

What is your sorting order?
