From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Sun, 27 Nov 2022 11:01:41 +0000
Message-ID: <203000.rc1032909829@nixpkgs.nixlore.dev>
In-Reply-To: <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev> <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#discussion_r1032909829
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -1221,15 +1176,6 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-smeySV1kReZyF9bRCunEr89IV219f9845wcHHI1zFz8="
>    },
> -  "vercel": {
> -    "hash": "sha256-/LHyNxal5Il/UzXdCKfVRzK/VVfSYMgoeKerWsedmho=",
> -    "homepage": "https://registry.terraform.io/providers/ondrejsika/vercel",
> -    "owner": "ondrejsika",
> -    "repo": "terraform-provider-vercel",

This case is even weirder. Even github detect the license here: https://github.com/vercel/terraform-provider-vercel/blob/main/LICENSE
