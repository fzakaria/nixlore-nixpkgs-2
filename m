From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Sun, 31 Oct 2021 14:07:50 +0000
Message-ID: <142602.rc739816039@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.e83600ad021e@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.e83600ad021e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r739816039
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gi-docgen/default.nix b/pkgs/development/tools/documentation/gi-docgen/default.nix
> @@ -29,6 +29,12 @@ python3.pkgs.buildPythonApplication rec {
>      })
>    ];
>  
> +  strictDeps = true;

Python packages are strict by default
