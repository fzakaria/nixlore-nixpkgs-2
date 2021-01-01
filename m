From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Fri, 01 Jan 2021 02:35:12 +0000
Message-ID: <107599.rc550721212@nixpkgs.nixlore.dev>
In-Reply-To: <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r550721212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +    # Note that the Arch PKGBUILD at
> +    # https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=vmware-ovftool
> +    # appears to use xvfb-run - this hasn't been proven necessary so far.
> +    #
> +    cp ${ovftoolSource} ./ovftool.bundle
> +    chmod +x ./ovftool.bundle
> +    ${ovftoolX86Unpacker}/bin/ovftool-unpacker ./ovftool.bundle -x ovftool
> +    rm -f ovftool.bundle

```suggestion
    rm ovftool.bundle
```
