From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.8.0 -> 0.8.1
Date: Thu, 01 Jul 2021 01:02:59 +0000
Message-ID: <128638.rc661902820@nixpkgs.nixlore.dev>
In-Reply-To: <128638.rc660989290@nixpkgs.nixlore.dev>
References: <128638@nixpkgs.nixlore.dev> <128638.rc660989290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128638#discussion_r661902820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -40,17 +40,17 @@ let
> [...]
> -  rev = "b2fe225f1afcfec4912976bdaa4a44caf3ca0842";
> +  version = "0.8.1";
> +  rev = "ef996c54db7c9504690b9f230a4a676ae1fb617f";
>  
>    src = fetchFromGitHub {
>      owner = "MaterializeInc";
>      repo = pname;
>      inherit rev;

The tag needs to point to the commit sha. If you are fetching the rev this needs to be verified on every update. Fetching the tag does not because github does not share them between forks. It makes no difference when building but makes updates for reviewers easier.
