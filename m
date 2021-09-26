From: "afwlehmann" <afwlehmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 21.06.0.28 -> 21.08.0.40; add glib-networking dependency
Date: Sun, 26 Sep 2021 07:16:29 +0000
Message-ID: <138109.rc716156326@nixpkgs.nixlore.dev>
In-Reply-To: <138109.rc716125398@nixpkgs.nixlore.dev>
References: <138109@nixpkgs.nixlore.dev> <138109.rc716125398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138109#discussion_r716156326
X-GitHub-Login: afwlehmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -102,6 +102,7 @@ stdenv.mkDerivation rec {
>  
>    runtimeDependencies = [
>      glib
> +    glib-networking

Will do.
