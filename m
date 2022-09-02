From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 17:03:08 +0000
Message-ID: <189397.rc961867087@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.a52d95ac10bd@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.a52d95ac10bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961867087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnomekbd/default.nix b/pkgs/development/libraries/libgnomekbd/default.nix
> @@ -25,6 +27,11 @@ stdenv.mkDerivation rec {
>      glib
>    ];
>  
> +  postPatch = ''

We are switching to meson in #182618, we can probably cherry-pick that to master.
