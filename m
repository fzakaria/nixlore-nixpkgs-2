From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 16.2.4
Date: Sat, 10 Dec 2022 16:36:54 +0000
Message-ID: <205456.rc1045106392@nixpkgs.nixlore.dev>
In-Reply-To: <205456.rc1045102340@nixpkgs.nixlore.dev>
References: <205456@nixpkgs.nixlore.dev> <205456.rc1045102340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205456#discussion_r1045106392
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -49,8 +49,8 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "vmware-workstation";
> -  version = "16.2.3";
> -  build = "19376536";
> +  version = "16.2.4";

I agree, maybe we should just backport 17.0.0 update from master, there is no breaking changes in that _major_ release anyway.
