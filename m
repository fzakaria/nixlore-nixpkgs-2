From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPerlPackage: fix patchShebangs when cross-compiling
Date: Sun, 23 Aug 2020 16:53:12 +0000
Message-ID: <95623.rc475241005@nixpkgs.nixlore.dev>
In-Reply-To: <95623.rc475239196@nixpkgs.nixlore.dev>
References: <95623@nixpkgs.nixlore.dev> <95623.rc475239196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95623#discussion_r475241005
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -28,7 +28,7 @@ let
>  
>      # TODO: Add a "dev" output containing the header files.
>      outputs = [ "out" "man" "devdoc" ] ++
> -      optional crossCompiling "dev";
> +      optional crossCompiling "mini";

Renaming `mini` to `miniperl` would make it more clear imho.
