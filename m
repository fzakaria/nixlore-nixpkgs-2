From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Thu, 16 Sep 2021 21:10:08 +0000
Message-ID: <137870.rc710488323@nixpkgs.nixlore.dev>
In-Reply-To: <137870.patch.577cd7432625@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev> <137870.patch.577cd7432625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#discussion_r710488323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17759,6 +17759,7 @@ with pkgs;
>  
>    libxml2 = callPackage ../development/libraries/libxml2 {
>      python = python3;
> +    inherit (darwin) libiconv;

```suggestion
```
