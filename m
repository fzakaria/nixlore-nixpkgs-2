From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagelfar: init at 1.3.3
Date: Fri, 06 Jan 2023 15:43:35 +0000
Message-ID: <199106.rc1063546611@nixpkgs.nixlore.dev>
In-Reply-To: <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
References: <199106@nixpkgs.nixlore.dev> <199106.patch.a181c29f9189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199106#discussion_r1063546611
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nagelfar/default.nix b/pkgs/development/tools/nagelfar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    tcl
> +    tcllib
> +  ];
> +
> +  dontUnpack    = true;

This is pretty inconsistent with the code style used in the rest of nixpkgs.
