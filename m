From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Wed, 03 May 2023 10:26:53 +0000
Message-ID: <229512.rc1183508298@nixpkgs.nixlore.dev>
In-Reply-To: <229512.rc1183438672@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev> <229512.rc1183438672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#discussion_r1183508298
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -23,6 +23,8 @@ final: prev: {
>      '';
>    };
>  
> +  "@antora/cli" = pkgs.antora;

See #229639
