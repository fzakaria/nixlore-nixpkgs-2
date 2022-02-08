From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gforth: 0.7.3 -> 0.7.9_20211111
Date: Tue, 08 Feb 2022 01:38:37 +0000
Message-ID: <146234.rc801198801@nixpkgs.nixlore.dev>
In-Reply-To: <146234.rc780725116@nixpkgs.nixlore.dev>
References: <146234@nixpkgs.nixlore.dev> <146234.rc780725116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146234#discussion_r801198801
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
> @@ -1,19 +1,40 @@
> [...]
> -    sha256 = "1c1bahc9ypmca8rv2dijiqbangm1d9av286904yw48ph7ciz4qig";
> +  src = fetchFromGitHub {
> +    owner = "forthy42";
> +    repo = "gforth";
> +    rev = version;
> +    inherit sha256;
>    };
> +  patches = [ ./fix-install-txt.patch ];

obsolete as of merge of https://github.com/forthy42/gforth/pull/36
