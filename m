From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: added ts-node
Date: Fri, 07 Jan 2022 00:14:01 +0000
Message-ID: <144802.rc779948583@nixpkgs.nixlore.dev>
In-Reply-To: <144802.patch.484ab3cd0c33@nixpkgs.nixlore.dev>
References: <144802@nixpkgs.nixlore.dev> <144802.patch.484ab3cd0c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144802#discussion_r779948583
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
> @@ -120864,6 +120981,39 @@ in
> [...]
> +      sources."@tsconfig/node16-1.0.2"
> +      sources."acorn-8.5.0"
> +      sources."acorn-walk-8.2.0"
> +      sources."arg-4.1.3"
> +      sources."create-require-1.1.1"
> +      sources."diff-4.0.2"
> +      sources."make-error-1.3.6"
> +      sources."yn-3.1.1"

you will need to add the peerdependencies to that list https://github.com/nocodb/nocodb/blob/master/packages/nocodb/Dockerfile#L28
typescript is defined as a peerdependency and not as a normal dependency.
I'm not sure if there is a setting to include peerdependencies in node2nix.
