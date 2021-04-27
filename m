From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Tue, 27 Apr 2021 16:44:52 +0000
Message-ID: <119904.rc621404113@nixpkgs.nixlore.dev>
In-Reply-To: <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.patch.af1774297d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r621404113
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd-utils/default.nix b/pkgs/os-specific/linux/drbd-utils/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +, libxslt
> +, docbook_xml_dtd_44
> +, docbook_xml_dtd_45
> +, kmod
> +
> +# drbd-utils are compiled twice, once with forOCR = true to extract
> +# its OCF definitions for use in the ocf-resource-agents derivation,
> +# then again with forOCR = false, where the ocf-resource-agents is

Typos:
```suggestion
# drbd-utils are compiled twice, once with forOCF = true to extract
# its OCF definitions for use in the ocf-resource-agents derivation,
# then again with forOCF = false, where the ocf-resource-agents is
```
