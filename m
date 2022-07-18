From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Mon, 18 Jul 2022 18:07:44 +0000
Message-ID: <179489.rc923676731@nixpkgs.nixlore.dev>
In-Reply-To: <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.patch.3c2cd351d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r923676731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +```nix
> +fetchurl {
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "";
> +};
> +```
> +
> +Hash mismatches generate an error message containing the correct sha256.

Not hash mismatches. A “mismatch” sort of carries a connotation of a discrepancy between the content and the hash. But again, the hash only serves as a sort of lookup key (in addition to some other attributes) so Nix just cares about cache “hit” vs “miss”.
