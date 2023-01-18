From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xneur: build with enchant2, enchant1: remove
Date: Wed, 18 Jan 2023 10:25:27 +0000
Message-ID: <211086.rc1073354101@nixpkgs.nixlore.dev>
In-Reply-To: <211086.patch.ed0995f446c8@nixpkgs.nixlore.dev>
References: <211086@nixpkgs.nixlore.dev> <211086.patch.ed0995f446c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211086#discussion_r1073354101
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xneur/default.nix b/pkgs/applications/misc/xneur/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation {
>    };
>  
>    nativeBuildInputs = [
> -    pkg-config intltool wrapGAppsHook
> +    autoreconfHook pkg-config intltool wrapGAppsHook

Maybe add it to separate line for easier `git blame`
