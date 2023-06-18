From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 18 Jun 2023 20:35:08 +0000
Message-ID: <225503.rc1233373589@nixpkgs.nixlore.dev>
In-Reply-To: <225503.rc1168037811@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.rc1168037811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1233373589
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -144,6 +293,72 @@ let
> [...]
> +          # metadata for texlive.combine
> +          passthru = {
> +            inherit pname version;
> +            tlType = "bin";
> +          };
> +          # shebang interpreters
> +          # TODO: package SNOBOL4
> +          buildInputs = [ bash perl python3 bin.luatex ruby tk ];

Allegedly fixed.
