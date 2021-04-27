From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Tue, 27 Apr 2021 16:44:27 +0000
Message-ID: <119904.rc621403758@nixpkgs.nixlore.dev>
In-Reply-To: <119904.patch.d71b0e895521@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev> <119904.patch.d71b0e895521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#discussion_r621403758
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/pacemaker/default.nix b/pkgs/misc/logging/pacemaker/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, libxslt
> +, pam
> +, pkg-config
> +, python3
> +
> +# Pacemaker is compiled twice, once with forOCR = true to extract its
> +# OCF definitions for use in the ocf-resource-agents derivation, then
> +# again with forOCR = false, where the ocf-resource-agents is provided

Typos:
```suggestion
# Pacemaker is compiled twice, once with forOCF = true to extract its
# OCF definitions for use in the ocf-resource-agents derivation, then
# again with forOCF = false, where the ocf-resource-agents is provided
```
