From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2htmlEx: remove
Date: Tue, 03 Nov 2020 10:23:31 +0000
Message-ID: <102525.rc516560979@nixpkgs.nixlore.dev>
In-Reply-To: <102525.patch.d4ad2a872382@nixpkgs.nixlore.dev>
References: <102525@nixpkgs.nixlore.dev> <102525.patch.d4ad2a872382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102525#discussion_r516560979
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6332,8 +6332,6 @@ in
>  
>    pdf2djvu = callPackage ../tools/typesetting/pdf2djvu { };
>  
> -  pdf2htmlEX = callPackage ../tools/typesetting/pdf2htmlEX { };

Could you please add this attribute to `top-level/aliases.nix`?
