From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsteg: init at 0.2.2
Date: Mon, 22 Mar 2021 00:10:26 +0000
Message-ID: <107190.rc598361899@nixpkgs.nixlore.dev>
In-Reply-To: <107190.patch.3e17811f0d0c@nixpkgs.nixlore.dev>
References: <107190@nixpkgs.nixlore.dev> <107190.patch.3e17811f0d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107190#discussion_r598361899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26363,6 +26363,8 @@ in
>  
>    zscroll = callPackage ../applications/misc/zscroll {};
>  
> +  zsteg = callPackage ../tools/security/zsteg {};

```suggestion
  zsteg = callPackage ../tools/security/zsteg { };
```
