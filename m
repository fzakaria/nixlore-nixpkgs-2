From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.buildLayeredImage: Fix cross compilation
Date: Thu, 19 Nov 2020 14:23:23 +0000
Message-ID: <104271.rc526925163@nixpkgs.nixlore.dev>
In-Reply-To: <104271.patch.8a3b33baed94@nixpkgs.nixlore.dev>
References: <104271@nixpkgs.nixlore.dev> <104271.patch.8a3b33baed94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104271#discussion_r526925163
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -56,6 +57,15 @@ let
>      done;
>    '';
>  
> +  # Map nixpkgs architecture to Docker notation

```suggestion
  # Map nixpkgs architecture to Docker notation
  # Reference: https://github.com/docker-library/official-images#architectures-other-than-amd64
```

Unless you have a more specific link.
