From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslViewer: 1.6.8 -> 2.0.5
Date: Wed, 16 Mar 2022 22:53:55 +0000
Message-ID: <164489.rc828514537@nixpkgs.nixlore.dev>
In-Reply-To: <164489.rc828495377@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev> <164489.rc828495377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489#discussion_r828514537
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,53 +1,40 @@
> [...]
> +      "-GNinja"
> +  ];
>  
>    meta = with lib; {
> -    description = "Live GLSL coding renderer";
> -    homepage = "http://patriciogonzalezvivo.com/2015/glslViewer/";
> -    license = licenses.bsd3;
> -    platforms = platforms.linux ++ platforms.darwin;

That's fine -- you can just assume it's still supported until somebody says otherwise. (In other words, please undo that :)

Otherwise we'd be removing and adding platforms in almost every commit :smile:
