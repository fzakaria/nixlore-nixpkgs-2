From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Sat, 26 Sep 2020 16:07:23 +0000
Message-ID: <98869.rc495470818@nixpkgs.nixlore.dev>
In-Reply-To: <98869.patch.7c1ce3b1e606@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev> <98869.patch.7c1ce3b1e606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#discussion_r495470818
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -30,13 +30,17 @@
> [...]
>    featureDependencies = {
>      # Storage plugins
>      udisks        = [ dbus ];
>      webdav        = [ curl expat ];
>      # Input plugins
>      curl          = [ curl ];
> +    # Disabled because the mpd binary has the wrong output of liburing in its
> +    # RUNPATH

Could you elaborate please?
