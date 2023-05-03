From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Wed, 03 May 2023 09:24:39 +0000
Message-ID: <229512.rc1183445360@nixpkgs.nixlore.dev>
In-Reply-To: <229512.rc1183438672@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev> <229512.rc1183438672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#discussion_r1183445360
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -23,6 +23,8 @@ final: prev: {
>      '';
>    };
>  
> +  "@antora/cli" = pkgs.antora;

There is not one yet, but @lilyinstarlight mentioned the idea of making one yesterday. Might wait with merging this until it's done.
