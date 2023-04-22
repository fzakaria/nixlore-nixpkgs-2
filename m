From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datetime: init at 5.1
Date: Sat, 22 Apr 2023 02:03:54 +0000
Message-ID: <215393.rc1174252203@nixpkgs.nixlore.dev>
In-Reply-To: <215393.rc1172969833@nixpkgs.nixlore.dev>
References: <215393@nixpkgs.nixlore.dev> <215393.rc1172969833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215393#discussion_r1174252203
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -362,6 +362,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - A new `virtualisation.rosetta` module was added to allow running `x86_64` binaries through [Rosetta](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) inside virtualised NixOS guests on Apple silicon. This feature works by default with the [UTM](https://docs.getutm.app/) virtualisation [package](https://search.nixos.org/packages?channel=unstable&show=utm&from=0&size=1&sort=relevance&type=packages&query=utm).
>  
> +- New module `python3Packages.datetime`

> Or should I not put anything in the changelog?

Yes. 
I didn't know this because I had never added it to the release note before, but I can't find a section about adding new packages in any of the past release notes.
