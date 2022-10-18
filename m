From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Tue, 18 Oct 2022 12:51:59 +0000
Message-ID: <196478.rc998168725@nixpkgs.nixlore.dev>
In-Reply-To: <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev> <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#discussion_r998168725
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3506,6 +3506,8 @@ with pkgs;
>  
>    wayland-proxy-virtwl = callPackage ../tools/wayland/wayland-proxy-virtwl { };
>  
> +  waynergy = callPackage ../tools/wayland/waynergy {};

```suggestion
  waynergy = callPackage ../tools/wayland/waynergy { };
```
