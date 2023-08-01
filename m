From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 01 Aug 2023 21:02:52 +0000
Message-ID: <245322.rc1281150487@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1280906459@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1280906459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1281150487
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -232,6 +232,8 @@ else let
>  
>    outputs = outputs';
>  
> +  referencesOnBuild = nativeBuildInputs ++ propagatedNativeBuildInputs;
> +  referencesOnHost = buildInputs ++ propagatedBuildInputs;
>    references = nativeBuildInputs ++ buildInputs

1c68dedefcb5ac3c2b2757fc076a1f9850c4c1a1 should improve this.   Let's see what OfBorg says.
