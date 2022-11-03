From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix licenses in various packages
Date: Thu, 03 Nov 2022 12:05:51 +0000
Message-ID: <199244.rc1012813569@nixpkgs.nixlore.dev>
In-Reply-To: <199244.patch.ad29005c504f@nixpkgs.nixlore.dev>
References: <199244@nixpkgs.nixlore.dev> <199244.patch.ad29005c504f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199244#discussion_r1012813569
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -109,6 +109,11 @@ in mkLicense lset) ({
>      fullName = "Apache License 2.0";
>    };
>  
> +  bitstreamVera = {
> +    spdxId = "Bitstream-Vera";
> +    fullName = "Bitstream Vera Font License";
> +  };

Not sure we can declare this a free license as it explicitly restricts modification if you don't rename it.

Normally this would be handled via trademarks, not the license (i.e. Rust), which would keep the license free but with a strict interpretation of the software freedoms, this could be considered unfree.

The OSD does explicitly allow this however: 

> The license may require derived works to carry a different name or version number from the original software.

https://opensource.org/osd
