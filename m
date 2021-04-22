From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnstwist: init at 20201228
Date: Thu, 22 Apr 2021 01:54:48 +0000
Message-ID: <120037.rc618020944@nixpkgs.nixlore.dev>
In-Reply-To: <120037.patch.3121998f6b83@nixpkgs.nixlore.dev>
References: <120037@nixpkgs.nixlore.dev> <120037.patch.3121998f6b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120037#discussion_r618020944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30921,6 +30921,8 @@ in
>      inherit (darwin) libresolv;
>    };
>  
> +  dnstwist = callPackage ../tools/networking/dnstwist {};

```suggestion
  dnstwist = callPackage ../tools/networking/dnstwist { };
```
