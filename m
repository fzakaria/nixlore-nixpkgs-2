From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sun, 08 May 2022 20:09:24 +0000
Message-ID: <171862.rc867536543@nixpkgs.nixlore.dev>
In-Reply-To: <171862.rc867488743@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.rc867488743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r867536543
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +
> +  dontBuild = true;
> +  dontPatch = true;
> +  dontConfigure = true;
> +
> +  meta = with lib; {
> +    description = "VMWare tools for working with OVF, OVA, and VMX images";
> +    license = licenses.unfree;

In the end added myself and left @numinit as maintainers. I did some modifications on the package, but I still feel like keeping the original maintainer would be the best because of the peculiar way this package is being processed.
