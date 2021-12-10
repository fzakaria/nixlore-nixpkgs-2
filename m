From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Fri, 10 Dec 2021 11:56:26 +0000
Message-ID: <136537.rc766621390@nixpkgs.nixlore.dev>
In-Reply-To: <136537.rc744271313@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev> <136537.rc744271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#discussion_r766621390
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -62,11 +64,17 @@ stdenv.mkDerivation rec {
> [...]
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
>      feedbackd
>      callaudiod
>      gtk3
>      libpeas
>      libgdata # required by some dependency transitively

WIP: https://github.com/NixOS/nixpkgs/pull/150044
