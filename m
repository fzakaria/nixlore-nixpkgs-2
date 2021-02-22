From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Mon, 22 Feb 2021 00:53:47 +0000
Message-ID: <113940.rc579896767@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.c035ba3446d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r579896767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -1,23 +1,41 @@
> [...]
> +      version = "2021-02-19";
> +      rev = "135af50b11a8e0d0032421c49e4d1158530d16fa";
> +      sha256 = "1fzwwf4yhs0xrg57576fhbh0vj9964l4ywyqcz6dd2xav2lkm9ks";
> +    };
> +    release = rec {
> +      pname = "bee-clef";
> +      version = "0.4.7";
> +      rev = "refs/tags/v${version}";

```suggestion
      rev = "v${version}";
```
