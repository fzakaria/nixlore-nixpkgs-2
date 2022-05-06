From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtctl: init at 0.52.0
Date: Fri, 06 May 2022 16:45:50 +0000
Message-ID: <171734.rc867002652@nixpkgs.nixlore.dev>
In-Reply-To: <171734.patch.ae23615248c7@nixpkgs.nixlore.dev>
References: <171734@nixpkgs.nixlore.dev> <171734.patch.ae23615248c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171734#discussion_r867002652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1203,6 +1203,8 @@ with pkgs;
>  
>    ventoy-bin = callPackage ../tools/cd-dvd/ventoy-bin { };
>  
> +  virtctl = callPackage ../tools/virtualization/kubevirt/virtctl.nix { };

```suggestion
  virtctl = callPackage ../tools/virtualization/kubevirt { };
```
Please rename the file to default.nix.
