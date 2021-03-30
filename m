From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] add protoc-gen-* for https://github.com/twitchtv/twirp
Date: Tue, 30 Mar 2021 08:18:47 +0000
Message-ID: <117944.rc603882137@nixpkgs.nixlore.dev>
In-Reply-To: <117944.patch.9583ac8d84ba@nixpkgs.nixlore.dev>
References: <117944@nixpkgs.nixlore.dev> <117944.patch.9583ac8d84ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117944#discussion_r603882137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -259,6 +259,16 @@ in
> [...]
> +
> +  protoc-gen-twirp = callPackage ../development/tools/protoc-gen-twirp {};
> +
> +  protoc-gen-twirp_php = callPackage ../development/tools/protoc-gen-twirp_php {};
> +
> +  protoc-gen-twirp_swagger = callPackage ../development/tools/protoc-gen-twirp_swagger {};
> +
> +  protoc-gen-twirp_typescript = callPackage ../development/tools/protoc-gen-twirp_typescript {};

```suggestion
  protoc-gen-go = callPackage ../development/tools/protoc-gen-go { };

  protoc-gen-twirp = callPackage ../development/tools/protoc-gen-twirp { };

  protoc-gen-twirp_php = callPackage ../development/tools/protoc-gen-twirp_php { };

  protoc-gen-twirp_swagger = callPackage ../development/tools/protoc-gen-twirp_swagger { };

  protoc-gen-twirp_typescript = callPackage ../development/tools/protoc-gen-twirp_typescript { };
```
