From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terraform-providers: various
Date: Sun, 27 Nov 2022 11:00:23 +0000
Message-ID: <203000.rc1032909600@nixpkgs.nixlore.dev>
In-Reply-To: <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
References: <203000@nixpkgs.nixlore.dev> <203000.patch.ef108aa7c3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203000#discussion_r1032909600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -804,15 +768,6 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-6ePPxdULuTzLdVzzr12BjLu/lBN+5yIUq8U8FVUw/PM="
>    },
> -  "nsxt": {
> -    "hash": "sha256-TOoRtCKdR1fBjk39dbMgBd7pDJGfjvkQAqfpJzWRwRg=",

This one also had a license but probably not picked up because it came without a .md extension: https://github.com/vmware/terraform-provider-nsxt/blob/master/LICENSE.txt
