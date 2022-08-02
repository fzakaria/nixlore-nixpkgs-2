From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Tue, 02 Aug 2022 17:08:55 +0000
Message-ID: <179489.rc935834937@nixpkgs.nixlore.dev>
In-Reply-To: <179489.rc932776461@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.rc932776461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r935834937
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +A common mistake is to update a fetcher’s URL, or a version parameter, without updating the hash.
> +
> +```nix
> +fetchurl {
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "1111111111111111111111111111111111111111111111111111";
> +};
> +```

Updated to a random example sha.
