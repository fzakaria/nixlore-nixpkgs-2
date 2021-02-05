From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add xdg_utils to runtime deps
Date: Fri, 05 Feb 2021 14:09:35 +0000
Message-ID: <112028.rc570992177@nixpkgs.nixlore.dev>
In-Reply-To: <112028.patch.6c609628688c@nixpkgs.nixlore.dev>
References: <112028@nixpkgs.nixlore.dev> <112028.patch.6c609628688c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112028#discussion_r570992177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
>    buildInputs = [ gsettings-desktop-schemas ] ++ systemLibs;
> +  propagatedBuildInputs = [ xdg_utils ];

Can we reuse the existing wrapper?
