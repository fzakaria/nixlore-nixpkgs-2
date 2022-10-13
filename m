From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 13 Oct 2022 22:41:47 +0000
Message-ID: <194705.rc995180501@nixpkgs.nixlore.dev>
In-Reply-To: <194705@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#discussion_r995180501
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/extension.nix b/pkgs/development/compilers/cudatoolkit/redist/extension.nix
> @@ -11,7 +11,7 @@ final: prev: let
>      "11.4" = ./manifests/redistrib_11.4.4.json;
>      "11.5" = ./manifests/redistrib_11.5.2.json;
>      "11.6" = ./manifests/redistrib_11.6.2.json;
> -    "11.7" = ./manifests/redistrib_11.7.0.json;

I'm confused whether we're doing the 11.7.1 upgrade in this PR or not... It appears as though the upgrade is still being done here but not in `pkgs/development/compilers/cudatoolkit/versions.toml`? Does `./manifests/redistrib_11.7.1.json` exist?
