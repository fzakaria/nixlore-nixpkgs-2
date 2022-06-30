From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler: new package
Date: Thu, 30 Jun 2022 21:22:23 +0000
Message-ID: <178813.rc911454745@nixpkgs.nixlore.dev>
In-Reply-To: <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev> <178813.patch.84a29ac20803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813#discussion_r911454745
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16670,6 +16670,8 @@ with pkgs;
>  
>    java-language-server = callPackage ../development/tools/java/java-language-server { };
>  
> +  jprofiler = callPackage ../development/tools/java/jprofiler { };

...Like this:
```suggestion
  jprofiler = callPackage ../development/tools/java/jprofiler {
    jdk = jdk11;
  };
```
