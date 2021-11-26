From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safe: 1.5.1 -> 1.6.1
Date: Fri, 26 Nov 2021 11:01:07 +0000
Message-ID: <147340.rc757412017@nixpkgs.nixlore.dev>
In-Reply-To: <147340.patch.b93e9efd75b0@nixpkgs.nixlore.dev>
References: <147340@nixpkgs.nixlore.dev> <147340.patch.b93e9efd75b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147340#discussion_r757412017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/safe/default.nix b/pkgs/tools/security/safe/default.nix
> @@ -1,22 +1,24 @@
>  { lib
> -, buildGoPackage
> +, buildGoModule
>  , fetchFromGitHub
>  }:
>  
>  with builtins;

Is that even used anywhere? I don't think so.
