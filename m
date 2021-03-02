From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Tue, 02 Mar 2021 16:25:19 +0000
Message-ID: <114821.rc585712566@nixpkgs.nixlore.dev>
In-Reply-To: <114821.patch.be38dc44f38b@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev> <114821.patch.be38dc44f38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#discussion_r585712566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -192,6 +192,8 @@ in
>  
>    castxml = callPackage ../development/tools/castxml { };
>  
> +  catatonit = callPackage ../applications/virtualization/catatonit {};

```suggestion
  catatonit = callPackage ../applications/virtualization/catatonit { };
```
