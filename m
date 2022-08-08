From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Mon, 08 Aug 2022 13:50:53 +0000
Message-ID: <185664.rc940266354@nixpkgs.nixlore.dev>
In-Reply-To: <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev> <185664.patch.46a27a657237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#discussion_r940266354
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -364,6 +364,8 @@ with pkgs;
>  
>    conftest = callPackage ../development/tools/conftest { };
>  
> +  colemak-dh = callPackage ../pkg/data/misc { };

```suggestion
  colemak-dh = callPackage ../data/misc/colemak-dh { };
```
