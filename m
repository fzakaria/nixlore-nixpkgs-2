From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: 21.06.0.28 -> 21.08.0.40; add glib-networking dependency
Date: Sun, 26 Sep 2021 02:12:31 +0000
Message-ID: <138109.rc716125398@nixpkgs.nixlore.dev>
In-Reply-To: <138109.patch.439c13bf15cd@nixpkgs.nixlore.dev>
References: <138109@nixpkgs.nixlore.dev> <138109.patch.439c13bf15cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138109#discussion_r716125398
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -102,6 +102,7 @@ stdenv.mkDerivation rec {
>  
>    runtimeDependencies = [
>      glib
> +    glib-networking

please add this to the parameters list at the top of the file. (Evaluation fails otherwise.)
