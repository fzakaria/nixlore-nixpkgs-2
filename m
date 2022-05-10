From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 18:53:31 +0000
Message-ID: <172366.rc869582298@nixpkgs.nixlore.dev>
In-Reply-To: <172366.patch.3e385d9a8262@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.patch.3e385d9a8262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869582298
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -72,6 +72,12 @@ with pkgs;
>    dhall = callPackage ./dhall { };
>  
>    makeWrapper = callPackage ./make-wrapper {};

Nit:
```suggestion
  makeWrapper = callPackage ./make-wrapper { };
```
