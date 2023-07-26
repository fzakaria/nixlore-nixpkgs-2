From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knxd: init at 0.14.59
Date: Wed, 26 Jul 2023 22:33:02 +0000
Message-ID: <244694.rc1275545380@nixpkgs.nixlore.dev>
In-Reply-To: <244694.patch.f5a0d549d3f8@nixpkgs.nixlore.dev>
References: <244694@nixpkgs.nixlore.dev> <244694.patch.f5a0d549d3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244694#discussion_r1275545380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5553,6 +5553,10 @@ with pkgs;
>  
>    klog = qt5.callPackage ../applications/radio/klog { };
>  
> +  knxd = callPackage ../servers/knxd {
> +    fmt = fmt_9;
> +  };

```suggestion
  knxd = callPackage ../servers/knxd { };
```

this usually breaks cross
