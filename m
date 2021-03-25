From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Thu, 25 Mar 2021 23:20:37 +0000
Message-ID: <117591.rc601899697@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r601899697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  };
> +
> +  kernelHeaders = pkgs.makeLinuxHeaders {
> +    arch = "arm64";
> +    version = "5.1";
> +    src = fetchurl {
> +      url =
> +        "https://android.googlesource.com/kernel/msm/+archive/db4bfbca77cf68e60e503f84074b853934bce55f.tar.gz";

```suggestion
      url = "https://android.googlesource.com/kernel/msm/+archive/db4bfbca77cf68e60e503f84074b853934bce55f.tar.gz";
```
