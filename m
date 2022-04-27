From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init new Nim rewrite at 0.3.6
Date: Wed, 27 Apr 2022 15:45:30 +0000
Message-ID: <170619.rc859959519@nixpkgs.nixlore.dev>
In-Reply-To: <170619.patch.25f1170a449d@nixpkgs.nixlore.dev>
References: <170619@nixpkgs.nixlore.dev> <170619.patch.25f1170a449d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170619#discussion_r859959519
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tridactyl-native/default.nix b/pkgs/tools/networking/tridactyl-native/default.nix
> @@ -1,44 +1,29 @@
> [...]
> -    description = "Tridactyl native messaging host application";
> -    homepage = "https://github.com/tridactyl/tridactyl";
> -    license = licenses.asl20;
> +    description =
> +      "Native messenger for Tridactyl, a vim-like Firefox webextension";
> +    homepage = "https://github.com/tridactyl/native_messenger";
> +    license = licenses.bsd2;
>      platforms = platforms.all;

Could set this to inherit platforms from Firefox or Nim.
