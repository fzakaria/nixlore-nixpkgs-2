From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reattach-to-user-namespace: 2.8 -> 2.9
Date: Tue, 17 Nov 2020 12:44:28 +0000
Message-ID: <104021.rc525125686@nixpkgs.nixlore.dev>
In-Reply-To: <104021.patch.49325a0d7f72@nixpkgs.nixlore.dev>
References: <104021@nixpkgs.nixlore.dev> <104021.patch.49325a0d7f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104021#discussion_r525125686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix b/pkgs/os-specific/darwin/reattach-to-user-namespace/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "reattach-to-user-namespace";
> -  version = "2.8";
> +  version = "2.9";
>  
>    src = fetchurl {

fetchFromGitHub could be used here.
