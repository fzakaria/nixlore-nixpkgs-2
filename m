From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xara: remove
Date: Wed, 24 Jun 2020 21:59:57 +0000
Message-ID: <91423.rc445195987@nixpkgs.nixlore.dev>
In-Reply-To: <91423.patch.842acd900024@nixpkgs.nixlore.dev>
References: <91423@nixpkgs.nixlore.dev> <91423.patch.842acd900024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91423#discussion_r445195987
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23120,8 +23120,6 @@ in
>      libpng = libpng12;
>    };
>  
> -  xara = callPackage ../applications/graphics/xara { };

maybe we should do:
```
xara = throw "xara has been removed from nixpkgs. Unmaintained since 2006" # added 2020-06-24
```
in aliases.nix
