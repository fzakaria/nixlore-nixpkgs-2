From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update win-spice / win-virtio
Date: Thu, 29 Jul 2021 08:18:40 +0000
Message-ID: <131865.rc678931068@nixpkgs.nixlore.dev>
In-Reply-To: <131865.patch.4e992dcdfc0c@nixpkgs.nixlore.dev>
References: <131865@nixpkgs.nixlore.dev> <131865.patch.4e992dcdfc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131865#discussion_r678931068
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/driver/win-spice/default.nix b/pkgs/applications/virtualization/driver/win-spice/default.nix
> @@ -2,50 +2,56 @@
> [...]
> +    sha256 = "19b64jv6pfimd54y0pphbs1xh25z41bbblz64ih6ag71w6azdxli";
>    };
>  
>    src_qxlwddm = fetchurl {
> -    url = "https://people.redhat.com/~vrozenfe/qxlwddm/qxlwddm-0.11.zip";
> -    sha256 = "082zdpbh9i3bq2ds8g33rcbcw390jsm7cqf46rrlx02x8r03dm98";
> +    url = "https://www.spice-space.org/download/windows/qxl-wddm-dod/qxl-wddm-dod-0.21/spice-qxl-wddm-dod-0.21.zip";
> +    sha256 = "0yjq54gxw3lcfghsfs4fzwipa9sgx5b1sn3fss6r5dm7pdvjp20q";

It wouldn't hurt if we would substitute those version numbers, too.
