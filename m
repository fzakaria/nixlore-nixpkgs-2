From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sun, 08 May 2022 14:54:46 +0000
Message-ID: <171862.rc867503084@nixpkgs.nixlore.dev>
In-Reply-To: <171862.rc867488743@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.rc867488743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r867503084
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

@numinit was the one who created the package, or at least know the what has been used here to package it. What I'm doing is recovering it because it was deleted on #150880 for using `openssl_1_0_2`, but now it uses `libressl` instead (which seems to work).

Should I still add myself as a maintainer?
