From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Fri, 29 Apr 2022 20:10:22 +0000
Message-ID: <164879.rc862115270@nixpkgs.nixlore.dev>
In-Reply-To: <164879.rc862103093@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev> <164879.rc862103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#discussion_r862115270
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
> @@ -14,44 +14,23 @@ let
> [...]
> +    sha256 = "sha256-I14nQL0H2rMga+RDdAjykqmf7QIZveA6oGWu5PfZ89s=";
>      fetchSubmodules = true;
>    };
>  
> -  # Two patches required to work with valhalla 3.1
> -  patches = [
> -    # require C++14 to match latest Valhalla
> -    (fetchpatch {

Good catch. Done with latest force-push!
