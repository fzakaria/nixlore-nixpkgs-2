From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: 1.4.18 -> 1.4.19
Date: Sat, 28 Aug 2021 15:17:17 +0000
Message-ID: <136037.rc697882266@nixpkgs.nixlore.dev>
In-Reply-To: <136037.patch.1c66a95877f6@nixpkgs.nixlore.dev>
References: <136037@nixpkgs.nixlore.dev> <136037.patch.1c66a95877f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136037#discussion_r697882266
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
> @@ -7,27 +7,19 @@
> [...]
> +    sha256 = "sha256-swapHA/ZO8QoDPwumMt6s5gf91oYe+oyk4EfRSyJqMg=";
>    };
>  
>    doCheck = false;
>  
>    configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ];
>  
>    # Upstream is aware of it; it may be in the next release.

Presumably this comment was referring to the patch that you removed?
