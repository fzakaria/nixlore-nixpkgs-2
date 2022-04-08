From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Fri, 08 Apr 2022 11:20:30 +0000
Message-ID: <167618.rc846011254@nixpkgs.nixlore.dev>
In-Reply-To: <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev> <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#discussion_r846011254
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +  makeFlags = [ "prefix=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    description = "A lightweight tool for hosting KVM guests";
> +    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git/tree/README";
> +    license = licenses.gpl2;

Is this gpl2 or later or only gpl2?
