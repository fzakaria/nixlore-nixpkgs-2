From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf_0_4: 0.4.1 -> 0.4.2
Date: Fri, 07 Oct 2022 11:58:08 +0000
Message-ID: <194909.rc990009181@nixpkgs.nixlore.dev>
In-Reply-To: <194909.patch.5aa3bf7eb9c4@nixpkgs.nixlore.dev>
References: <194909@nixpkgs.nixlore.dev> <194909.patch.5aa3bf7eb9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194909#discussion_r990009181
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdwarf/default.nix b/pkgs/development/libraries/libdwarf/default.nix
> @@ -4,5 +4,5 @@ callPackage ./common.nix rec {
>    url = "https://www.prevanders.net/libdwarf-${version}.tar.gz";
>    sha512 = "e0f9c88554053ee6c1b1333960891189e7820c4a4ddc302b7e63754a4cdcfc2acb1b4b6083a722d1204a75e994fff3401ecc251b8c3b24090f8cb4046d90f870";
>    buildInputs = [ zlib libelf ];
> -  knownVulnerabilities = [ "CVE-2022-32200" ];
> +  knownVulnerabilities = [ "CVE-2022-32200" "CVE-2022-39170" ];

I might be misunderstanding what `knownVulnerabilities` is for, but shouldn't both of these CVEs be _removed_?  Both have been resolved as far as I can tell moving from `0.4.1` to `0.4.2`.
