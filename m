From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] your-editor: 1203 -> 1206
Date: Tue, 09 Nov 2021 20:54:51 +0000
Message-ID: <145241.rc746030854@nixpkgs.nixlore.dev>
In-Reply-To: <145241.patch.c23ce426e1e8@nixpkgs.nixlore.dev>
References: <145241@nixpkgs.nixlore.dev> <145241.patch.c23ce426e1e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145241#discussion_r746030854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "your-editor";
> -  version = "1203";
> +  version = "1205";

This should be using the unstable-XXX-XX-XX version format.
