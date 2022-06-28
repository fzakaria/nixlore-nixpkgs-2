From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Tue, 28 Jun 2022 21:50:03 +0000
Message-ID: <179489.rc909025343@nixpkgs.nixlore.dev>
In-Reply-To: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r909025343
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +```
> +
> +**This will reuse the old contents**. Remember to invalidate the hash argument by setting the sha256 to all 0s.
> +
> +```nix
> +fetchurl {
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "0000000000000000000000000000000000000000000000000000";

since nix 2.4 this can just be empty to achieve the same effect

https://github.com/nixos/nix/commit/762273f1fd48b2b2f2bbedca65abfd4c07b5af05
