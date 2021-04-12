From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix python mpv module
Date: Mon, 12 Apr 2021 00:41:08 +0000
Message-ID: <119194.rc611271172@nixpkgs.nixlore.dev>
In-Reply-To: <119194.rc611258529@nixpkgs.nixlore.dev>
References: <119194@nixpkgs.nixlore.dev> <119194.rc611258529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119194#discussion_r611271172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
> @@ -16,10 +16,10 @@ buildPythonPackage rec {
>  
>    buildInputs = [ mpv ];
>  
> -  postPatch = ''
> +  patchPhase = ''

postPatch is run in patchPhase when it isn't overwriten. There shouldn't be any difference.
