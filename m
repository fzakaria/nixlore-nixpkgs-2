From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: init at 0.3.4
Date: Wed, 05 Apr 2023 23:35:35 +0000
Message-ID: <221863.rc1159126860@nixpkgs.nixlore.dev>
In-Reply-To: <221863.patch.aea8ccf67e40@nixpkgs.nixlore.dev>
References: <221863@nixpkgs.nixlore.dev> <221863.patch.aea8ccf67e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221863#discussion_r1159126860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -39116,6 +39116,8 @@ with pkgs;
>  
>    zoneminder = callPackage ../servers/zoneminder { };
>  
> +  zrok-bin = callPackage ../tools/networking/zrok-bin { };

```suggestion
  zrok = callPackage ../tools/networking/zrok { };
```
please set meta.sourceProvenance to reflect this
