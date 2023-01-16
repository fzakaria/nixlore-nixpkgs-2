From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagelfar: init at 1.3.3
Date: Mon, 16 Jan 2023 14:53:29 +0000
Message-ID: <199106.rc1071331990@nixpkgs.nixlore.dev>
In-Reply-To: <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
References: <199106@nixpkgs.nixlore.dev> <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199106#discussion_r1071331990
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nagelfar/default.nix b/pkgs/development/tools/nagelfar/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [
> +    tcl
> +    tcllib
> +    tk
> +  ];
> +
> +  buildCommand = "";

I meant just doing the entire build in `buildCommand`, including what's currently in `installPhase`.
