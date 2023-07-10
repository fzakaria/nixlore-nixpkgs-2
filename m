From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 3.5.1 -> 3.6.0
Date: Mon, 10 Jul 2023 16:34:54 +0000
Message-ID: <242665.rc1258574567@nixpkgs.nixlore.dev>
In-Reply-To: <242665.rc1258554905@nixpkgs.nixlore.dev>
References: <242665@nixpkgs.nixlore.dev> <242665.rc1258554905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242665#discussion_r1258574567
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -80,8 +80,6 @@ stdenv.mkDerivation rec {
>    pythonPath = with python310Packages; [ numpy requests ];
>  
>    postPatch = ''

I think it's fine. Chances aren't bad we need to do more patching at some point.
