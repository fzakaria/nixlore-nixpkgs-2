From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Fri, 13 Jan 2023 02:29:43 +0000
Message-ID: <210256.rc1068858188@nixpkgs.nixlore.dev>
In-Reply-To: <210256.patch.5873421888a2@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev> <210256.patch.5873421888a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#discussion_r1068858188
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38492,5 +38492,7 @@ with pkgs;
>  
>    tuner = callPackage ../applications/audio/tuner { };
>  
> +  locate-dominating-file = callPackage ../development/tools/locate-dominating-file { };

```suggestion
  locate-dominating-file = callPackage ../tools/misc/locate-dominating-file { };
```

This is not a tool restricted to developers. Anyone seeking a file in a filesystem can use this.
