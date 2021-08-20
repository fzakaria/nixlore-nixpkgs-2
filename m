From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purism-ectool: init at 0.3.5
Date: Fri, 20 Aug 2021 21:23:16 +0000
Message-ID: <134999.rc693225850@nixpkgs.nixlore.dev>
In-Reply-To: <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev> <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999#discussion_r693225850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -326,6 +326,8 @@ with pkgs;
>  
>    deviceTree = callPackage ../os-specific/linux/device-tree {};
>  
> +  purism-ec-tool = callPackage ../os-specific/linux/purism/ectool.nix {};

```suggestion
  purism-ec-tool = callPackage ../os-specific/linux/purism/ectool {};
```
