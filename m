From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/gear: 22.08.0 -> 22.08.1
Date: Mon, 12 Sep 2022 15:00:28 +0000
Message-ID: <190334.rc968531418@nixpkgs.nixlore.dev>
In-Reply-To: <190334.patch.f5e995a8d61c@nixpkgs.nixlore.dev>
References: <190334@nixpkgs.nixlore.dev> <190334.patch.f5e995a8d61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190334#discussion_r968531418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
> @@ -4,1867 +4,1867 @@
>  
>  {
>    akonadi = {
> -    version = "22.08.0";
> +    version = "22.08.1";
>      src = fetchurl {
> -      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-22.08.0.tar.xz";

Future diffs would be smaller and easier to read by using `${version}` in these strings.
