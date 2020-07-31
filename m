From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockertools: fix buildLayeredImage nix-store permissions
Date: Fri, 31 Jul 2020 07:39:15 +0000
Message-ID: <94243.rc463454088@nixpkgs.nixlore.dev>
In-Reply-To: <94243.patch.f5db415e2f75@nixpkgs.nixlore.dev>
References: <94243@nixpkgs.nixlore.dev> <94243.patch.f5db415e2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94243#discussion_r463454088
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -382,4 +382,40 @@ rec {
>      contents = pkgs.bashInteractive;
>    };
>  
> +  # buildLayeredImage with unprivileged user

```suggestion
  # buildLayeredImage with non-root user
```
