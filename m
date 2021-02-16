From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Tue, 16 Feb 2021 07:45:02 +0000
Message-ID: <112302.rc576607449@nixpkgs.nixlore.dev>
In-Reply-To: <112302.rc571661057@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.rc571661057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r576607449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/moodle/moodle-utils.nix b/pkgs/servers/web-apps/moodle/moodle-utils.nix
> @@ -8,15 +8,16 @@ let
> [...]
>      ...
>    }:
>    stdenv.mkDerivation (a // {
>      name = name;
>  
>      inherit pluginType;
> -    inherit configurePhase buildPhase;
> +    inherit configurePhase buildPhase buildInputs;

I think this should be reverted.
