From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looseversion: init at 1.0.3
Date: Sun, 12 Feb 2023 18:10:00 +0000
Message-ID: <214807.rc1103849930@nixpkgs.nixlore.dev>
In-Reply-To: <214807.patch.52a12e09bdff@nixpkgs.nixlore.dev>
References: <214807@nixpkgs.nixlore.dev> <214807.patch.52a12e09bdff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214807#discussion_r1103849930
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5563,6 +5563,8 @@ self: super: with self; {
>  
>    loopy = callPackage ../development/python-modules/loopy { };
>  
> +  looseversion = callPackage ../development/python-modules/looseversion {};

```suggestion
  looseversion = callPackage ../development/python-modules/looseversion { };
```
