From: "kadel" <kadel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crc: 2.6.0 -> 2.11.0
Date: Thu, 08 Dec 2022 14:01:30 +0000
Message-ID: <205126.rc1043387135@nixpkgs.nixlore.dev>
In-Reply-To: <205126.rc1043301922@nixpkgs.nixlore.dev>
References: <205126@nixpkgs.nixlore.dev> <205126.rc1043301922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205126#discussion_r1043387135
X-GitHub-Login: kadel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -40,22 +43,20 @@ buildGoModule rec {
> [...]
> -    "-X github.com/code-ready/crc/pkg/crc/version.podmanVersion=${podmanVersion}"
> -    "-X github.com/code-ready/crc/pkg/crc/version.commitSha=${gitCommit}"
> -    "-X github.com/code-ready/crc/pkg/crc/segment.WriteKey=${writeKey}"
> +    "-X github.com/crc-org/crc/pkg/crc/version.crcVersion=${version}"
> +    "-X github.com/crc-org/crc/pkg/crc/version.ocpVersion=${openShiftVersion}"
> +    "-X github.com/crc-org/crc/pkg/crc/version.okdVersion=${okdVersion}"
> +    "-X github.com/crc-org/crc/pkg/crc/version.podmanVersion=${podmanVersion}"
> +    "-X github.com/crc-org/crc/pkg/crc/version.commitSh=${gitCommit}"

ah, thank you for catching this 👍
