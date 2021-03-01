From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Mon, 01 Mar 2021 22:03:22 +0000
Message-ID: <114628.rc585082333@nixpkgs.nixlore.dev>
In-Reply-To: <114628.rc584366172@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.rc584366172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r585082333
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "jart";
> +    repo = "cosmopolitan";
> +    rev = "94afa982c35d4322999b5591f6d41d5cfc3f19a5";
> +    sha256 = "sha256-LaXkFMoArg5LUw4AdyhOqxzSJLdQCwHVBK2+lXVmxuI=";
> +  };
> +
> +  postPatch = ''
> +    sed -i -e "s|/usr/bin/env bash|/bin/sh|" build/findtmp

~should we revert to the sed?~ the removal of the third_party is what does this... keeping as is.
