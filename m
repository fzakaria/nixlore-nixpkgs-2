From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Thu, 05 Jan 2023 14:48:22 +0000
Message-ID: <209034.rc1062556407@nixpkgs.nixlore.dev>
In-Reply-To: <209034.rc1061598414@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev> <209034.rc1061598414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#discussion_r1062556407
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ov/default.nix b/pkgs/tools/text/ov/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    "tail"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Feature-rich terminal-based text viewer";
> +    homepage = "https://noborus.github.io/ov";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

`buildGoModule` has default `platforms`:
https://github.com/NixOS/nixpkgs/blob/245eff71712fa7e157810c9278ccf4c98ced842e/pkgs/build-support/go/module.nix#L306
