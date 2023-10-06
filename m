From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: fix evaluation with Nix 2.3
Date: Fri, 06 Oct 2023 12:11:27 +0000
Message-ID: <259365.rc1348638842@nixpkgs.nixlore.dev>
In-Reply-To: <259365.rc1348636960@nixpkgs.nixlore.dev>
References: <259365@nixpkgs.nixlore.dev> <259365.rc1348636960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259365#discussion_r1348638842
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/extension.nix b/pkgs/development/compilers/cudatoolkit/redist/extension.nix
> @@ -89,9 +89,9 @@ let
>      in
>      {
>        # features : Attr Set (String PackageFeatureAttrs)
> -      features = processManifest ./manifests/redistrib_features_${fullCudaVersion}.json;
> +      features = processManifest "./manifests/redistrib_features_${fullCudaVersion}.json";

Done and pushed already :-)
