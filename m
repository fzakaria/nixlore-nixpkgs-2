From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: add support for plugins
Date: Fri, 22 Sep 2023 18:29:27 +0000
Message-ID: <256710.rc1334704613@nixpkgs.nixlore.dev>
In-Reply-To: <256710.rc1334688215@nixpkgs.nixlore.dev>
References: <256710@nixpkgs.nixlore.dev> <256710.rc1334688215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256710#discussion_r1334704613
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -306,6 +306,21 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +      {name = "fanout"; repo = "github.com/networkservicemesh/fanout"; version = "v1.9.1";}
> +    ];
> +    vendorHash = "<sha256 hash>";
> +  };
> +};
> +```
> +To get the necessary sha256 hash, set `vendorHash = "";`. The build will fail and produce your sha256 hash in the error message. You should copy that hash and use it for your `vendorHash`.
> +Please note! If you use this feature, you will not receive updates to CoreDNS when you upgrade your system. To update CoreDNS, you'll have to update `vendorHash`; for that, set `vendorHash = "";` again and follow the steps above.

Yeah, this section was a little too detailed and repetitive IMO. I've streamlined it.
