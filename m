From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 07 Mar 2022 10:10:27 +0000
Message-ID: <161221.rc820555698@nixpkgs.nixlore.dev>
In-Reply-To: <161221@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r820555698
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29362,6 +29362,8 @@ with pkgs;
>  
>    unigine-valley = callPackage ../applications/graphics/unigine-valley { };
>  
> +  unigine_heaven = callPackage ../applications/graphics/unigine_heaven { };

```suggestion
  unigine-heaven = callPackage ../applications/graphics/unigine_heaven { };
```
