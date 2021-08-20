From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: init at 2.0
Date: Fri, 20 Aug 2021 14:26:13 +0000
Message-ID: <134910.rc692989869@nixpkgs.nixlore.dev>
In-Reply-To: <134910.rc692856709@nixpkgs.nixlore.dev>
References: <134910@nixpkgs.nixlore.dev> <134910.rc692856709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134910#discussion_r692989869
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    doxygen
> +    flex
> +    git
> +    swig4
> +  ];
> +
> +  buildInputs = [
> +    boost172

Boost doesn't guarantee backward compatibility between minor versions and they are pretty explicit in their dependencies about this exact version (not so much for the other library dependencies).
