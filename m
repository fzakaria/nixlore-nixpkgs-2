From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Fri, 15 Oct 2021 14:40:32 +0000
Message-ID: <126990.rc729881844@nixpkgs.nixlore.dev>
In-Reply-To: <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev> <126990.patch.27ea8a9b82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r729881844
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    patchShebangs ./linux/installer/bin/build-installpkg.sh \
> +      ./linux/installer/common/sdk/createTarball.sh \
> +      ./linux/installer/common/sdk/install.sh
> +  '';
> +
> +  dontConfigure = true;
> +
> +  # SDK built with stackprotector produces broken encalves which crash at runtime.

```suggestion
  # SDK built with stackprotector produces broken enclaves which crash at runtime.
```
