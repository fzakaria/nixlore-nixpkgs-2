From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Thu, 13 Apr 2023 13:01:29 +0000
Message-ID: <201027.rc1165488882@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.552e3fe49817@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.552e3fe49817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1165488882
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -1,190 +1,131 @@
> [...]
> +  artifactRuntimeDeps = [
> +    atk
> +    glib
> +    gtk3
> +    libepoxy
> +  ];
> +
> +  self =

consider renaming this to `unwrapped`
