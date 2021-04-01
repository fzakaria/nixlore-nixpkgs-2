From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Thu, 01 Apr 2021 19:44:11 +0000
Message-ID: <118018.rc605903638@nixpkgs.nixlore.dev>
In-Reply-To: <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev> <118018.patch.b2aa1f9d7a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#discussion_r605903638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -681,6 +681,38 @@ rec {
>      in
>      result;
>  
> +  # Merge the tarballs of images built with buildImage into a single
> +  # tarball that contains all images. Running `docker load` on the resulting
> +  # tarball with load the images into the docker daemon.

```suggestion
  # tarball will load the images into the docker daemon.
```
