From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friture: 0.48 -> 0.49
Date: Sun, 20 Mar 2022 20:43:22 +0000
Message-ID: <164475.rc830670595@nixpkgs.nixlore.dev>
In-Reply-To: <164475.rc830670423@nixpkgs.nixlore.dev>
References: <164475@nixpkgs.nixlore.dev> <164475.rc830670423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164475#discussion_r830670595
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/friture/default.nix b/pkgs/applications/audio/friture/default.nix
> @@ -28,15 +28,6 @@ in py.buildPythonApplication rec {
>      rtmixer
>    ];
>  
> -  patches = [
> -    # Backported fix that resolves an issue with setuptools packaging
> -    (fetchpatch {

You're right, I totally forgot about that. Fixed it now
