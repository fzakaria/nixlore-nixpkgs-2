From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsum: init
Date: Wed, 04 Aug 2021 09:10:01 +0000
Message-ID: <132626.rc682435065@nixpkgs.nixlore.dev>
In-Reply-To: <132626.patch.5dde5ea73e53@nixpkgs.nixlore.dev>
References: <132626@nixpkgs.nixlore.dev> <132626.patch.5dde5ea73e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132626#discussion_r682435065
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -125,6 +125,7 @@ rec {
>    # And we cannot untar it, because then we cannot preserve permissions etc.
>    tarsum = runCommand "tarsum" {
>      nativeBuildInputs = [ go ];
> +    disallowedReferences = [ go ];

Instance of https://github.com/NixOS/nixpkgs/issues/132637 (no action required here now)
