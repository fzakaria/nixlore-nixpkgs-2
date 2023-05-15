From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: fix missing libraries
Date: Mon, 15 May 2023 08:40:43 +0000
Message-ID: <232008.rc1193520414@nixpkgs.nixlore.dev>
In-Reply-To: <232008.patch.1985c1f8ac20@nixpkgs.nixlore.dev>
References: <232008@nixpkgs.nixlore.dev> <232008.patch.1985c1f8ac20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232008#discussion_r1193520414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -93,6 +94,7 @@ stdenv.mkDerivation rec {
>      libxcb
>      libxkbcommon
>      libxcrypt
> +    libxcrypt-legacy

You probably only want one libxcrypt
