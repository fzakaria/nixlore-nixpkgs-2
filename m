From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] doc/builders/fetchers: Add examples, reduce sentence complexity
Date: Fri, 29 Jul 2022 00:33:44 +0000
Message-ID: <179489.rc932775502@nixpkgs.nixlore.dev>
In-Reply-To: <179489.rc923664852@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev> <179489.rc923664852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489#discussion_r932775502
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
> @@ -1,12 +1,39 @@
> [...]
> +```nix
> +fetchurl {
> +  url = "http://www.example.org/hello-1.1.tar.gz";
> +  sha256 = "1111111111111111111111111111111111111111111111111111";
> +};
> +```
> +
> +**This will reuse the old contents**. Remember to invalidate the hash argument by setting the sha256 to an empty string.

```suggestion
**This will reuse the old contents**.
Remember to invalidate the hash argument, in this case by setting the `sha256` attribute to an empty string.
```
