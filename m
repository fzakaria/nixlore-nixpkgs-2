From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.yoda: 1.9.6 -> 1.9.7
Date: Tue, 27 Dec 2022 19:26:17 +0000
Message-ID: <207439.rc1057871357@nixpkgs.nixlore.dev>
In-Reply-To: <207439.rc1056676820@nixpkgs.nixlore.dev>
References: <207439@nixpkgs.nixlore.dev> <207439.rc1056676820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207439#discussion_r1057871357
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/yoda/default.nix b/pkgs/development/libraries/physics/yoda/default.nix
> @@ -1,19 +1,40 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    python
> +  ] ++ (with python.pkgs; [
> +    numpy
> +    matplotlib
> +  ]) ++ lib.optional withRootSupport [

Updated
