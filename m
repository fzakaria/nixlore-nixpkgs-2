From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Clean up
Date: Mon, 15 Nov 2021 18:15:14 +0000
Message-ID: <145460.rc749571953@nixpkgs.nixlore.dev>
In-Reply-To: <145460.rc749521967@nixpkgs.nixlore.dev>
References: <145460@nixpkgs.nixlore.dev> <145460.rc749521967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145460#discussion_r749571953
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -57,28 +53,21 @@ rec {
>          between the flexibility of Ant and the convenience of a
>          build-by-convention behavior.
>        '';
> -      homepage = "http://www.gradle.org/";
> +      homepage = "https://docs.gradle.org/${version}/";

TBH I don't know. Just thought that this might be more relevant. Happy to revert.
