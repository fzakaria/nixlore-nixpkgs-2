From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pitch-black: init at unstable-2019-07-23
Date: Mon, 24 Jan 2022 23:02:14 +0000
Message-ID: <156622.rc791221287@nixpkgs.nixlore.dev>
In-Reply-To: <156622.patch.3c11ba0c0d28@nixpkgs.nixlore.dev>
References: <156622@nixpkgs.nixlore.dev> <156622.patch.3c11ba0c0d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156622#discussion_r791221287
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23874,6 +23874,8 @@ with pkgs;
>  
>    penna = callPackage ../data/fonts/penna { };
>  
> +  Pitch-Black = callPackage ../data/themes/pitch-black {};

Same as my other comment

```suggestion
  pitch-black = callPackage ../data/themes/pitch-black {};
```
