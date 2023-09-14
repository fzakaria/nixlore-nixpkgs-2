From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.markdown2: 2.4.8 -> 2.4.10
Date: Thu, 14 Sep 2023 08:00:50 +0000
Message-ID: <254936.rc1325539651@nixpkgs.nixlore.dev>
In-Reply-To: <254936.rc1325220396@nixpkgs.nixlore.dev>
References: <254936@nixpkgs.nixlore.dev> <254936.rc1325220396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254936#discussion_r1325539651
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
> @@ -29,6 +33,16 @@ buildPythonPackage rec {
> [...]
> +  passthru.optional-dependencies = {
> +    code_syntax_highlighting = [
> +      pygments
> +    ];
> +    wavedrom = [
> +      wavedrom
> +    ];
> +    all = [ pygments wavedrom ];

I'm not a huge fan of this, but I don't really want to spend a lot of time on this PR, so I just went with it.
