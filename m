From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 15:15:50 +0000
Message-ID: <174072.rc879578320@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.d56d8c466974@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.d56d8c466974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879578320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice/default.nix b/pkgs/development/libraries/libimobiledevice/default.nix
> @@ -2,45 +2,51 @@
> [...]
>    nativeBuildInputs = [
>      autoreconfHook
> -    libtool
>      pkg-config
>    ];
>  
>    propagatedBuildInputs = [
> -    glib

Does this no longer depend on glib? Check the `Requires` field in the pkg-config file in `${dev}/lib/pkgconfig`.
